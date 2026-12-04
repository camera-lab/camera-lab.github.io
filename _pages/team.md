---
title: team
layout: default
permalink: /team
excerpt: "Team"
title: "Team"
---

{% assign people_sorted = site.team | sort: 'joined'  %}
{% assign role_array = "pi|researcher|postdoc|gradstudent|intern|visiting|others|alumni" | split: "|" %}

<h2>Current members</h2>
<div style="align:left;">
{% for role in role_array %}
{% assign people_in_role = people_sorted | where: 'position', role %}

{% if role != 'alumni' %}
{% for profile in people_sorted %}
{% if profile.position contains role %}

<div class="list-item-people">
<hr>
<p class="list-post-title">
{% if profile.avatar %}
<a href="{{ site.url }}{{ site.baseurl }}{{ profile.url }}"><img class="profile-thumbnail"  src="{{ site.url }}{{site.baseurl}}/assets/images/member/{{profile.avatar}}"></a>
{% else %}
<a href="{{ site.url }}{{ site.baseurl }}{{ profile.url }}"><img class="profile-thumbnail"  src="{{ site.url }}{{site.baseurl}}/assets/images/member/bio.jpg"></a>
{% endif %}
</p>
<p>
<a class="name" href="{{ site.url }}{{ site.baseurl }}{{ profile.url }}">{{ profile.name }}</a>  
<br>
<span>
{% if profile.position=='pi' %}
{% assign pos = 'PI' %}
{% elsif profile.position=='researcher' %}
{% assign pos = 'Research Faculty' %}
{% elsif profile.position=='postdoc' %}
{% assign pos = 'Postdoc' %}
{% elsif profile.position=='gradstudent' %}
{% assign pos = 'Graduate student' %}
{% elsif profile.position=='visiting' %}
{% assign pos = 'Visiting' %}
{% elsif profile.position=='intern' %}
{% assign pos = 'Intern' %}
{% elsif profile.position=='others' %}
{% assign pos = 'Others' %}
{% endif %}
{{ pos }}{% if profile.position != 'pi' and profile.joined %} since {{ profile.joined }}{% endif %}
</span>  
</p>
<p style="text-align:left;">
{% if profile.email %}
<a href="mailto:{{ profile.email }}"><i class="fa fa-envelope fa-align-left fa-lg"></i></a> 
{% endif %}
{% if profile.scholar  %}
<a href="{{ profile.scholar }}"><i class="ai ai-google-scholar icon-align-left fa-lg" ></i></a>
{% endif %}
{% if profile.web %}
<a href="{{ profile.web }}"><i class="fa fa-globe fa-align-left fa-lg"></i></a> 
{% endif %}
{% if profile.github  %}
<a href="https://github.com/{{ profile.github }}"><i class="fa fa-github fa-align-left fa-lg"></i></a>
{% endif %}
{% if profile.orcid  %}
<a href="https://orcid.org/{{ profile.orcid }}"><i class="ai ai-orcid icon-align-left fa-lg" ></i></a> 
{% endif %}
{% if profile.twitter  %}
<a href="https://twitter.com/{{ profile.twitter }}"><i class="fa fa-twitter fa-align-left fa-lg"></i></a>
{% endif %}
{% if profile.linkedin  %}
<a href="https://www.linkedin.com/in/{{ profile.linkedin }}"><i class="fa fa-linkedin fa-align-left fa-lg"></i></a>
{% endif %}
</p>
</div>
{% endif %}
{% endfor %}

{% for profile in site.data.external_members %}
{% if profile.position contains role %}
<div class="list-item-people">
<hr>
<p class="list-post-title">
<a href="{{ profile.web }}"><img class="profile-thumbnail" src="{{ site.url }}{{site.baseurl}}/assets/images/member/{{profile.avatar}}" alt="{{ profile.name }}"></a>
</p>
<p>
<a class="name" href="{{ profile.web }}">{{ profile.name }}</a>
<br>
<span>{{ profile.position_label }}</span>
</p>
<p style="text-align:left;">
{% if profile.email %}
<a href="mailto:{{ profile.email }}" aria-label="Email {{ profile.name | escape }}"><i class="fa fa-envelope fa-lg" aria-hidden="true"></i></a>
{% endif %}
{% if profile.scholar %}
<a href="{{ profile.scholar }}"><i class="ai ai-google-scholar icon-align-left fa-lg"></i></a>
{% endif %}
{% if profile.web %}
<a href="{{ profile.web }}"><i class="fa fa-globe fa-align-left fa-lg"></i></a>
{% endif %}
{% if profile.github %}
<a href="https://github.com/{{ profile.github }}"><i class="fa fa-github fa-align-left fa-lg"></i></a>
{% endif %}
</p>
</div>
{% endif %}
{% endfor %}

{% endif %}
{% endfor %}

</div>

<style>
.alumni-list {
  display: grid;
  grid-template-columns: minmax(0, 1fr);
  gap: 0 2.4rem;
  margin: 2rem 0 3rem;
}
@media (min-width: 768px) {
  .alumni-list {
    grid-template-columns: minmax(0, 1fr) minmax(0, 1.15fr);
    align-items: start;
  }
}
.alumni-list h2 {
  font-size: 1.06em;
  line-height: 1.3;
  margin: 1.5rem 0 0.65rem;
}
.alumni-list table {
  width: 100%;
  margin: 0 0 1.4rem;
  border: 1px solid #d9e5e1;
  font-size: 0.94em;
}
.alumni-list th,
.alumni-list td {
  padding: 0.34em 0.65em;
  line-height: 1.35;
  text-align: left;
  vertical-align: top;
  border: 0;
  border-bottom: 1px solid #d9e5e1;
  overflow-wrap: anywhere;
}
.alumni-list th {
  background-color: var(--hku-ece-green);
  color: #fff;
  font-weight: 600;
}
.alumni-list th:first-child { width: 52%; }
.alumni-list th:last-child,
.alumni-list td:last-child {
  width: 1%;
  text-align: right;
  white-space: nowrap;
  font-variant-numeric: tabular-nums;
}
.alumni-list tbody tr:nth-child(even) { background-color: var(--hku-ece-mist); }
.alumni-list td a { text-underline-offset: 0.15em; }
</style>

<div class="alumni-list" markdown="1">

<div class="alumni-column" markdown="1">

## Former Members of Arizona Camera Lab

| Name             | Role             | Year      |
| ---------------- | ---------------- | --------- |
| [Dr. Greg Nero](https://camera-lab.github.io/team/greg_nero.html)        | Graduate Student | 2020–2025 |
| [Dr. Zhipeng Dong](https://camera-lab.github.io/team/zhipeng_dong.html)     | Graduate Student | 2021–2026 |
| [Dr. Xiao Wang](https://camera-lab.github.io/team/xiao_wang.html)        | Graduate Student | 2021–2026 |
| [Gordon Hageman](https://camera-lab.github.io/team/gordon_hageman.html)   | Graduate Student | 2022      |
| [Dr. Shengtai Zhu](https://camera-lab.github.io/team/shengtai_zhu.html)     | Graduate Student | 2023–2026 |
| [Dr. Ni Chen](https://ni-chen.github.io/) | Research Faculty | 2024 |

## Former Members of Photonic Systems Group



| Name                         | Role / Degree | Year |
| ---------------------------- | ------ | ---- |
| Eric Abbott                  | M.Sc   |      |
| [Dr. Michal Balberg](https://stg.ric.org.il/wp-content/uploads/2020/11/Michal_Balberg_CV_Nov2020_publish.pdf) | Postdoc | 1998–2001 |
| [Dr. George Barbastathis](https://arts.mit.edu/cast/symposia/being-material/participants/george-barbastathis/) | Postdoc | 1997–1999 |
| Dr. Scott Basinger           | Ph.D.  | 1996 |
| Colin Byrne                  |        |      |
| Dr. Geng-Sheng (Alan) Chen   | Ph.D.  | 1993 |
| Dr. Matt Fetterman           | Ph.D.  |      |
| Jason Gallicchio             |        |      |
| [Dr. Junpeng Guo](https://www.uah.edu/nmdc/faculty-staff/junpeng-guo)              | Ph.D.  | 1998 |
| Dr. Kent Hill                | Ph.D.  | 1995 |
| Dr.  Jose Jimenez            | Ph.D.  |      |
| Dr. Andrew J. (A.J.) Johnson | Ph.D.  |      |
| Dr. Hai Lin                  | Ph.D.  |      |
| Dr. Daniel Marks             | Ph.D.  | 2001 |
| Dr. Rick Morrison            | Ph.D.  |      |
| Dr. Ken Purchase             | Ph.D.  | 1998 |
| Andrew Rittgers              |        |      |
| Ronald Stack                 |        |      |
| Marc Talbot                  |        |      |
| Dr. Richard Tarkka           | Ph.D.  |      |
| Dr. Remy Tumbar              | Ph.D.  | 2001 |

</div>

<div class="alumni-column" markdown="1">

## Former Members of DISP


| Name                        | Role                  | Year |
| --------------------------- | --------------------- | ---- |
| [Dr. Chengyu Wang](https://camera-lab.github.io/team/chengyu_wang.html)                | Graduate Student      | 2017–2022 |
| [Dr. Qian Huang](https://camera-lab.github.io/team/qian_huang.html)                  | Graduate Student      | 2018–2022 |
| [Dr. Minghao Hu](https://camera-lab.github.io/team/minghao_hu.html)                  | Graduate Student      | 2018–2023 |
| Steve Feller                | AWARE project manager |      |
| Leah Goldsmith              | group administrator   |      |
| Dr. Mehadi Hassan | Ph.D. | 2017 |
| Dr. Ruoyu Zhu | Ph.D. | 2017 |
| Dr. Daniel Marks | Ph.D. (Illinois) | 2001 |
| Dr. Joel Greenberg          | CAXI program leader   |      |
| Dr. Ken MacCabe | Ph.D. (UNC) | 2014 |
| Paul Vosburgh               | instrument maker      |      |
| Dr. Kalyani Krishnamurthy | Postdoc |  |
| Dr. Jun Niu | Postdoc |  |
| [Dr. Sean Pang](https://creol.ucf.edu/wp-content/uploads/sites/2/2018/10/AnnualReport2015.pdf#page=41) | Postdoc |  |
| Dr. Alex Mrozack | Ph.D. | 2014 |
| Dr. Evan Chen | Ph.D. | 2015 |
| Dr. Tsung Han Tsai | Ph.D. | 2016 |
| Dr. Andrew Holmgren | Ph.D. | 2016 |
| Dr. Patrick Llull | Ph.D. | 2016 |
| Lauren Bange                |                       |      |
| Dr. Orges Furxhi | Postdoc |  |
| Sally Gewalt                | Senior Staff          |      |
| Joanna Clark                | Staff                 |      |
| Dr. David Kittle | Ph.D. | 2013 |
| Dr. Amar Chawla             | Staff                 |      |
| Dr. Se Hoon Lim | Ph.D. | 2012 |
| [Dr. Joonku Hahn](https://research.knu.ac.kr/en/persons/joonku-hahn/) | Postdoc | 2009–2011 |
| Dr. Kerkil Choi | Postdoc |  |
| Dr. Ashwin Wagadarikar | Ph.D. | 2010 |
| Dr. Cristina Fernandez | Ph.D. | 2010 |
| Dr. Nathan Hagen | Postdoc |  |
| Dr. Nikos Pitisianis        | Staff                 |      |
| Dr. Andrew Portnoy | Ph.D. | 2009 |
| [Dr. Renu John](https://bme.iith.ac.in/Renuweb/index.html) | Postdoc | 2006–2008 |
| Dr. Mohan Shankar | Ph.D. | 2007 |
| Dr. Yangqia Wang | Postdoc |  |
| Dr. Scott McCain | Ph.D. | 2007 |
| [Dr. Michael Gehm](https://ece.duke.edu/people/michael-gehm/) | Postdoc | 2003–2005 |
| Dr. Evan Cull | Ph.D. | 2006 |
| Dr. John Burchett           |                       |      |
| [Dr. Qi Hao](https://www.sustech.edu.cn/en/faculties/haoqi.html) | Ph.D. | 2006 |
| James Adelmen               |                       |      |
| John Bower                  |                       |      |
| Dr. Unnikrishnan Gopinathan |                       |      |
| David Kowalski              |                       |      |
| Dr. Santosh Narayankhedkar  |                       |      |
| Dr. Prasant Potuluri | Ph.D. | 2004 |
| Adam Saltzman               |                       |      |
| Harsha Setty                |                       |      |
| Dr. Alan Shang              |                       |      |
| Dr. Arnab Sinha             |                       |      |
| Mike Sullivan               |                       |      |
| Lin Wang                    |                       |      |
| Zhanglei Wang               |                       |      |
| Mingbo Xu                   |                       |      |
| Dr. Yunhui Zheng | Ph.D. | 2005 |
| Zhaochun Xu                 |                       |      |

</div>

</div>
