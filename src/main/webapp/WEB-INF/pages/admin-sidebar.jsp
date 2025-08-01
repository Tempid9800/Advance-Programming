<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>

<style>
  /* Sidebar Styles - NeuroCare Theme */
  .sidebar {
    width: 250px;
    background-color: white;
    color: #2b2d42;
    position: fixed;
    height: 100vh;
    z-index: 100;
    box-shadow: 2px 0 10px rgba(0,0,0,0.1);
    transition: all 0.3s ease;
    overflow-y: auto;
  }

  .sidebar-header {
    padding: 17px 20px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid rgba(0,0,0,0.1);
  }

  .sidebar-header a {
    color: #5d5fef;
    font-size: 1.5rem;
    text-decoration: none;
    font-weight: bold;
  }

  .sidebar-header a span {
    color: #2b2d42;
  }

  .sidebar-nav ul {
    list-style-type: none;
    padding: 15px 0;
  }

  .sidebar-nav ul li {
    margin: 5px 15px;
  }

  .sidebar-nav ul li a {
    padding: 12px 20px;
    display: flex;
    align-items: center;
    text-decoration: none;
    color: #2b2d42;
    border-radius: 8px;
    transition: all 0.3s;
    font-weight: 500;
  }

  .sidebar-nav ul li a i {
    margin-right: 12px;
    font-size: 18px;
    width: 24px;
    text-align: center;
    color: #5d5fef;
  }

  .sidebar-nav ul li a:hover,
  .sidebar-nav ul li.active a {
    background-color: #5d5fef;
    color: white;
  }

  .sidebar-nav ul li a:hover i,
  .sidebar-nav ul li.active a i {
    color: white;
  }

  .sidebar-footer {
    position: absolute;
    bottom: 0;
    width: 100%;
    padding: 15px;
    border-top: 1px solid rgba(0,0,0,0.1);
  }

  .sidebar-footer a {
    color: #ef476f;
    padding: 12px 20px;
    display: flex;
    align-items: center;
    border-radius: 8px;
    text-decoration: none;
    transition: all 0.3s;
    font-weight: 500;
  }

  .sidebar-footer a:hover {
    background-color: #ef476f;
    color: white;
  }

  .sidebar-footer a i {
    margin-right: 12px;
    font-size: 18px;
    width: 24px;
    text-align: center;
  }

  /* Mobile Toggle */
  .mobile-toggle {
    display: none;
    background: none;
    border: none;
    color: #2b2d42;
    font-size: 1.5rem;
    cursor: pointer;
  }

  /* Responsive Styles */
  @media screen and (max-width: 768px) {
    .sidebar {
      transform: translateX(-100%);
    }
    
    .sidebar.sidebar-open {
      transform: translateX(0);
    }
    
    .mobile-toggle {
      display: block;
    }
  }
</style>

<aside class="sidebar">
  <div class="sidebar-header">
    <a href="${pageContext.request.contextPath}/">Neuro <span>Care</span></a>
    <button id="sidebar-toggle" class="mobile-toggle">
      <i class="fas fa-bars"></i>
    </button>
  </div>
  <nav class="sidebar-nav">
    <ul>
      <li class="nav-dashboard">
        <a href="${pageContext.request.contextPath}/admin/dashboard"
          ><i class="fas fa-chart-line"></i> Dashboard</a
        >
      </li>
      <li class="nav-users">
        <a href="${pageContext.request.contextPath}/admin/users"
          ><i class="fas fa-users"></i> Users</a
        >
      </li>
      <li class="nav-doctors">
        <a href="${pageContext.request.contextPath}/admin/doctors"
          ><i class="fas fa-user-md"></i> Doctors</a
        >
      </li>
      <li class="nav-appointments">
        <a href="${pageContext.request.contextPath}/admin/appointments"
          ><i class="far fa-calendar-alt"></i> Appointments</a
        >
      </li>
    </ul>
  </nav>
  <div class="sidebar-footer">
    <a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
  </div>
</aside>

<script>
  // Toggle sidebar on mobile
  document.getElementById('sidebar-toggle').addEventListener('click', function() {
    document.querySelector('.sidebar').classList.toggle('sidebar-open');
  });
</script>