document.addEventListener('DOMContentLoaded', () => {
    // Theme Toggle Logic
    const themeToggle = document.getElementById('theme-toggle');
    const body = document.body;

    themeToggle.addEventListener('click', () => {
        body.classList.toggle('dark-mode');
        const isDark = body.classList.contains('dark-mode');
        
        // Update icon based on theme
        const icon = themeToggle.querySelector('svg');
        if (isDark) {
            icon.innerHTML = '<path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path>';
        } else {
            icon.innerHTML = '<circle cx="12" cy="12" r="5"/><path d="M12 1v2M12 21v2M4.22 4.22l1.42 1.42M18.36 18.36l1.42 1.42M1 12h2M21 12h2M4.22 19.78l1.42-1.42M18.36 5.64l1.42-1.42"/>';
        }
    });

    // Navigation Logic
    const navItems = document.querySelectorAll('.nav-item');
    const views = document.querySelectorAll('.view');

    navItems.forEach(item => {
        item.addEventListener('click', (e) => {
            e.preventDefault();
            const viewId = item.getAttribute('data-view');
            
            if (viewId === 'logout') {
                switchView('login');
                return;
            }

            // Update nav active state
            navItems.forEach(nav => nav.classList.remove('active'));
            item.classList.add('active');

            switchView(viewId);
        });
    });

    function switchView(viewId) {
        views.forEach(view => {
            view.classList.remove('active');
            if (view.id === viewId) {
                view.classList.add('active');
                // Hide bottom nav if on login
                const bottomNav = document.querySelector('.bottom-nav');
                bottomNav.style.display = viewId === 'login' ? 'none' : 'flex';
            }
        });
    }

    // Login Form Logic
    const loginForm = document.getElementById('login-form');
    if (loginForm) {
        loginForm.addEventListener('submit', (e) => {
            e.preventDefault();
            const btn = loginForm.querySelector('.login-btn');
            btn.innerHTML = '<span class="loading-dots">Logging in...</span>';
            btn.disabled = true;

            setTimeout(() => {
                switchView('dashboard');
                btn.innerHTML = 'Login';
                btn.disabled = false;
                // Reset nav to home
                navItems.forEach(nav => nav.classList.remove('active'));
                document.querySelector('[data-view="dashboard"]').classList.add('active');
            }, 1500);
        });
    }

    // Add entry animations
    const cards = document.querySelectorAll('.stat-card, .action-btn, .policy-card');
    cards.forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275)';
        
        setTimeout(() => {
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, 100 * index);
    });
});
