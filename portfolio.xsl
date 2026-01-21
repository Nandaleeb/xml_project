<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:param name="sectionId"/>
    <xsl:template match="/portfolio">
      <xsl:variable name="section" select="content/section[@id=$sectionId]"/>
      <html>
      <head>
        <title><xsl:value-of select="$section/heading"/></title>
        <link rel="stylesheet" href="styles/style.css" />
        <script>
        function showThankYouAlert(event) {
  event.preventDefault();
  alert('Thank you for contacting me!');
}
        </script>

      </head>
      <body>
        <nav>
          <ul>
            <li><a href="index.html">Home</a></li>
            <li><a href="about.html">About</a></li>
            <li><a href="projects.html">Projects</a></li>
            <li><a href="contact.html">Contact</a></li>
          </ul>
        </nav>
            <main>
              <section id="{$sectionId}">
                <h1><xsl:value-of select="$section/heading"/></h1>
                <xsl:if test="$section/text">
                  <p><xsl:value-of select="$section/text"/></p>
                </xsl:if>
                <!-- Show images only on home section -->
                <xsl:if test="$sectionId = 'home'">
                  <div class="gallery">
                    <xsl:for-each select="images/img">
                      <img src="{ @src }" alt="{ @alt }" />
                    </xsl:for-each>
                  </div>
                </xsl:if>
                <xsl:if test="$section/skills">
                  <h3>Skills</h3>
                  <ul>
                    <xsl:for-each select="$section/skills/skill">
                      <li><xsl:value-of select="."/></li>
                    </xsl:for-each>
                  </ul>
                </xsl:if>
                <xsl:if test="$section/project">
                  <h3>Projects</h3>
                  <div class="projects-grid">
                    <xsl:for-each select="$section/project">
                      <div class="project-card">
                        <img src="{image/@src}" alt="{image/@alt}"/>
                        <div class="project-info">
                          <h3><xsl:value-of select="title"/></h3>
                          <p><xsl:value-of select="description"/></p>
                        </div>
                      </div>
                    </xsl:for-each>
                  </div>
                </xsl:if>
                <!-- Contact page: separate divs for form and info -->
                <xsl:if test="$sectionId = 'contact'">
                  <div class="contact-info">
                    <xsl:if test="$section/form">
                      <form action="#" method="post" onsubmit="showThankYouAlert(event)">
                        <xsl:for-each select="$section/form/field">
                          <div class="form-group">
                            <label><xsl:value-of select="@label"/></label>
                            <xsl:choose>
                              <xsl:when test="@type='textarea'">
                                <textarea name="{@name}" required="required" placeholder="Type your message here"></textarea>
                              </xsl:when>
                              <xsl:when test="@type='select'">
                                <select name="{@name}" required="required">
                                  <xsl:for-each select="option">
                                    <option value="{ @value }"><xsl:value-of select="."/></option>
                                  </xsl:for-each>
                                </select>
                              </xsl:when>
                              <xsl:otherwise>
                                <input type="{@type}" name="{@name}" required="required" placeholder="Your input here"/>
                              </xsl:otherwise>
                            </xsl:choose>
                          </div>
                        </xsl:for-each>
                        <input type="submit" value="Send"/>
                      </form>
                    </xsl:if>
                  </div>
                  <div class="contact-info-container">
                    <xsl:if test="$section/contactinfo">
                      <div>
                        <p><strong>Email:</strong> <xsl:value-of select="$section/contactinfo/email"/></p>
                        <p><strong>Phone:</strong> <xsl:value-of select="$section/contactinfo/phone"/></p>
                        <p><strong>Social:</strong>
                          <ul>
                            <xsl:for-each select="$section/contactinfo/social/link">
                              <li><a href="{@href}"><xsl:value-of select="."/></a></li>
                            </xsl:for-each>
                          </ul>
                        </p>
                      </div>
                    </xsl:if>
                  </div>
                </xsl:if>
              </section>
                    </main>
        <!-- Footer for all pages -->
        <footer style="background:#222; color:#fff; padding:1em 0; text-align:center;">
          <p><xsl:value-of select="footer/text" /></p>
          <p>
            <xsl:for-each select="footer/links/link">
              <a href="{ @href }" style="color:#ffd700; text-decoration:underline;"><xsl:value-of select="." /></a>
              <xsl:if test="position() != last()"> | </xsl:if>
            </xsl:for-each>
          </p>
        </footer>
      </body>
      </html>
    </xsl:template>
</xsl:stylesheet>

