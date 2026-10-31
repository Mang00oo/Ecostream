const express = require('express');
const jwt = require('jsonwebtoken');
const User = require('../models/User');

const router = express.Router();

router.get('/check', (req, res) => {
    const authHeader = req.headers.authorization;
    const token = authHeader && authHeader.split(' ')[1];

    if (!token) return res.status(401).json({ authState: 'no' });

    jwt.verify(token, process.env.PASSWORD, async (err, user) => {
        if (err) return res.status(403).json({ authState: 'no' });
        if (user.userID != 'none') {
            const dbUser = await User.findById(user.userID);
            if (user.userID != 'none' && dbUser.password && user.password != dbUser.password) {
                return res.status(403).json({ authState: 'no' })
            } else {
                return res.send({
                    authState: "profile",
                });
            }
        } else {
            return res.json({
                authState: "noProfile",
            });
        }
    });
});
router.post('/master', (req, res) => {
    const password = req.body.password;
    if (password == process.env.PASSWORD) {
        const newToken = jwt.sign({ userID: 'none', password: '' }, process.env.PASSWORD, { expiresIn: '7d' });
        res.json({
            success: true,
            token: newToken,
        });
    } else {
        res.status(403).json({
            success: false,
        });
    }
    
});
router.post('/login', async (req, res) => {
    const authHeader = req.headers.authorization;
    const token = authHeader && authHeader.split(' ')[1];

    const user = req.body.user;
    const password = req.body.password;
    const dbUser = await User.findById(user);
    
    jwt.verify(token, process.env.PASSWORD, (err, decoded) => {
        if (err) {
            return res.status(403).json({success: false});
        }
        if (password == dbUser.password) {
            const newToken = jwt.sign({ userID: dbUser, password: password }, process.env.PASSWORD, { expiresIn: '7d' });
            res.json({ success: true, token: newToken });
        } else {
            res.status(403).json({success: false});
        }
        
    });
});
router.get('/logout', (req, res) => {
    const newToken = jwt.sign({ userID: 'none', password: '' }, process.env.PASSWORD, { expiresIn: '7d' });
    res.json({
        success: true,
        token: newToken,
    });
});

async function authMiddleware(req, res, next) {
    const authHeader = req.headers.authorization;
    const token = authHeader && authHeader.split(' ')[1];

    if (!token) return res.status(401).json({ message: 'No token provided' });

    jwt.verify(token, process.env.PASSWORD, async (err, user) => {
        if (err) return res.status(403).json({ message: 'Invalid or expired token' });
        if (user.userID != 'none') {
            const dbUser = await User.findById(user.userID);
            if (user.userID != 'none' && dbUser.password && user.password != dbUser.password) {
                return res.status(403).json({ message: 'Invalid profile password' })
            }
        }
        // Attach decoded user payload to request
        req.user = user;
        next(); // Pass control to the next handler
    });
}

module.exports = {authMiddleware, router};