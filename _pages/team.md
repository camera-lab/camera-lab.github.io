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
{{ pos }} since {{ profile.joined }}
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
| [Greg Nero]({{ '/team/greg_nero' | relative_url }})        | Graduate Student | 2020–2025 |
| [Zhipeng Dong]({{ '/team/zhipeng_dong' | relative_url }})     | Graduate Student | 2021–2026 |
| [Xiao Wang]({{ '/team/xiao_wang' | relative_url }})        | Graduate Student | 2021–2026 |
| [Gordon Hageman]({{ '/team/gordon_hageman' | relative_url }})   | Graduate Student | 2022      |
| [Shengtai Zhu]({{ '/team/shengtai_zhu' | relative_url }})     | Graduate Student | 2023–2026 |

## Former Members of Photonic Systems Group



| Name                         | Role / Degree | Year |
| ---------------------------- | ------ | ---- |
| Eric Abbott                  | M.Sc   |      |
| Dr. Michal Balberg           | Ph.D.  |      |
| [Dr. George Barbastathis](https://ilpstex.mit.edu/content/faculty-profiles/george-barbastathis) | Postdoc |  |
| Dr. Scott Basinger           | Ph.D.  | 1996 |
| Colin Byrne                  |        |      |
| Dr. Geng-Sheng (Alan) Chen   | Ph.D.  | 1993 |
| Dr. Matt Fetterman           | Ph.D.  |      |
| Jason Gallicchio             |        |      |
| Dr. Junpeng Guo              | Ph.D.  | 1998 |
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
| [Chengyu Wang]({{ '/team/chengyu_wang' | relative_url }})                | Graduate Student      | 2017–2022 |
| [Qian Huang]({{ '/team/qian_huang' | relative_url }})                  | Graduate Student      | 2018–2022 |
| [Minghao Hu]({{ '/team/minghao_hu' | relative_url }})                  | Graduate Student      | 2018–2023 |
| Steve Feller                | AWARE project manager |      |
| Leah Goldsmith              | group administrator   |      |
| Dr. Mehadi Hassan           |                       | 2017 |
| Dr. Ruoyu Zhu               |                       | 2017 |
| Dr. Daniel Marks            |                       | 2001 |
| Dr. Joel Greenberg          | CAXI program leader   |      |
| Dr. Ken MacCabe             |                       | 2014 |
| Paul Vosburgh               | instrument maker      |      |
| Dr. Kalyani Krishnamurthy   | postdoc               |      |
| Dr. Jun Niu                 | postdoc               |      |
| Dr. Sean Pang               | postdoc               |      |
| Dr. Alex Mrozack            |                       | 2014 |
| Dr. Evan Chen               |                       | 2015 |
| Dr. Tsung Han Tsai          |                       | 2016 |
| Dr. Andrew Holmgren         |                       | 2016 |
| Dr. Patrick Llull           |                       | 2016 |
| Lauren Bange                |                       |      |
| Dr. Orges Furxhi            | postdoc               |      |
| Sally Gewalt                | Senior Staff          |      |
| Joanna Clark                | Staff                 |      |
| Dr. David Kittle            |                       | 2013 |
| Dr. Amar Chawla             | Staff                 |      |
| Dr. Se Hoon Lim             |                       | 2012 |
| Dr. Joonku Hahn             | postdoc               |      |
| Dr. Kerkil Choi             | postdoc               |      |
| Dr. Ashwin Wagadarikar      |                       | 2010 |
| Dr. Cristina Fernandez      |                       | 2010 |
| Dr. Nathan Hagen            | postdoc               |      |
| Dr. Nikos Pitisianis        | Staff                 |      |
| Dr. Andrew Portnoy          |                       | 2009 |
| Dr. Renu John               | postdoc               |      |
| Dr. Mohan Shankar           |                       | 2007 |
| Dr. Yangqia Wang            | postdoc               |      |
| Dr. Scott McCain            |                       | 2007 |
| Dr. Michael Gehm            | postdoc               |      |
| Dr. Evan Cull               |                       | 2006 |
| Dr. John Burchett           |                       |      |
| Dr. Qi Hao                  |                       | 2006 |
| James Adelmen               |                       |      |
| John Bower                  |                       |      |
| Dr. Unnikrishnan Gopinathan |                       |      |
| David Kowalski              |                       |      |
| Dr. Santosh Narayankhedkar  |                       |      |
| Dr. Prasant Potuluri        |                       | 2004 |
| Adam Saltzman               |                       |      |
| Harsha Setty                |                       |      |
| Dr. Alan Shang              |                       |      |
| Dr. Arnab Sinha             |                       |      |
| Mike Sullivan               |                       |      |
| Lin Wang                    |                       |      |
| Zhanglei Wang               |                       |      |
| Mingbo Xu                   |                       |      |
| Dr. Yunhui Zheng            |                       | 2005 |
| Zhaochun Xu                 |                       |      |

</div>

</div>
