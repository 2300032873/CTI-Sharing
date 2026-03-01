console.log('Node.js is working!')
console.log('Version:', process.version)
console.log('Current directory:', process.cwd())

try {
    const fs = require('fs')
    console.log('File system access: OK')
    
    const path = require('path')
    console.log('Path module: OK')
    
    console.log('\nAll basic Node.js features are working!')
    console.log('You can proceed with the installation.')
} catch (error) {
    console.error('Error:', error.message)
}
