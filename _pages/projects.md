---
layout: page
title: Projects
permalink: /projects/
description: Research projects in 3D vision, motion reconstruction, and generative modeling.
nav: true
nav_order: 2
research:
  - title: MVInter
    venue: WACV 2027 · Accepted
    url: https://att100.github.io/MVInter/
    image: mvinter.webp
    summary: Recovering the 3D body meshes of two people from multiple cameras, even when they obscure each other during close interactions.
  - title: 4D Human Motion Reconstruction in VR
    venue: WACV 2026
    url: https://att100.github.io/MV4DHMR/
    image: mv4dhmr_wacv2026.png
    summary: Reconstructing people and their surroundings from synchronized video so viewers can explore the scene in virtual reality.
  - title: Multi-Cali Anything
    venue: IROS 2025 · Oral
    url: https://wanghewei16.github.io/Multi-Cali-Anything/
    image: multicalianything_iros2025.png
    summary: Calibrating large camera arrays with dense image features and structure from motion across multiple frames.
---

<div class="project-list">
  {% for project in page.research %}
    <a href="{{ project.url }}">
      <img src="{{ project.image | prepend: '/assets/img/publication_preview/' | relative_url }}" alt="" loading="lazy">
      <div>
        <small>{{ project.venue }}</small>
        <h2>{{ project.title }}</h2>
        <p>{{ project.summary }}</p>
      </div>
    </a>
  {% endfor %}
  {% assign projects = site.projects | sort: 'importance' %}
  {% for project in projects %}
    <a href="{{ project.url | relative_url }}">
      <img src="{{ project.img | relative_url }}" alt="" loading="lazy">
      <div>
        <h2>{{ project.title }}</h2>
        <p>{{ project.description }}</p>
      </div>
    </a>
  {% endfor %}
</div>
