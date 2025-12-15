// Proxy Auto-Configuration (PAC) / Web Proxy Auto-Discovery (WPAD) for js-based the Fat web-browser.
// --------------------------------------------------------------------------------------------------
// TIP: if required, then rename it to: proxy.pac --> wpad.dat

function FindProxyForURL(url, host) {

if (url.substring(0, 4) == "ftp:" ||
    url.substring(0, 6) == "gopher:") return "DIRECT";

if (dnsDomainIs(host, "localhost") ||
    dnsDomainIs(host, ".lib") ||
    dnsDomainIs(host, ".org") ||
    dnsDomainIs(host, ".com")) return "DIRECT";

// remove ads
//if (shExpMatch(url, "*/ads/*") ||
//    shExpMatch(url, "*/ad/*") ||
//    shExpMatch(url, "*/share.js*") ||
//    shExpMatch(url, "*/share.php*")) return "PROXY 0.0.0.0";

// forward: i2p, yacy, tor
if (dnsDomainIs(host, ".i2p")) return "PROXY 127.0.0.1:4444";
if (dnsDomainIs(host, ".yacy")) return "PROXY 127.0.0.1:10000";
if (dnsDomainIs(host, ".onion") ||
    dnsDomainIs(host, ".exit")) return "SOCKS5 127.0.0.1:9050";

// bypass internet censorship with proxy
if (dnsDomainIs(host, ".youtube.com") ||
    dnsDomainIs(host, ".googlevideo.com") ||
    dnsDomainIs(host, "s.ytimg.com") ||
    dnsDomainIs(host, ".me")) return "PROXY 127.0.0.1:8888";

// all to your ips (clearnet)
return "DIRECT";
}
