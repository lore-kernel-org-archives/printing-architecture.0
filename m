Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.255.209.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795794416;
	b=dTbpw45bV+DM+IstD6rTEUgYw/psSahgEy06ARSIgDmWBwi2oEiW2Ya5YcqFTGwm2gD5
	 IVbnvW2CcDID0xKZsDGuKoBoPiJSl8laOa64KEFzF+lPKdfTpN20NCB4ds/NfKZYJNfM8
	 wYXG5291FMq00AndawG6k0w4+IuMy1H+4RtCoBus0R6ns8oIOj07+0qezEDEwSy9Wdhrk
	 ippwGNNo1fVi1xOnB2Zx7/0oGTPj9NhpH3AGItRyKr+XLL6XB5FQi6r+qYprunELjsYDd
	 dwgd2k+4dQzOi6rhQ7qJaZVHLnxrFJGYi//FUKrjR+30x2zaHfM2ZdTgQNyie9ZegPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795794416;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Date:Subject:Message-Id:To:
	 X-Mailer;
	bh=qpSB43fUiLlTci6kEmVZo8Fpm3DBguW9Sf61K6eDCH4=;
	b=Tu/UVq+Kpk+nJdidc0fYppl7dqMc7Mq2wnIgaK4Au7s4Sn3AjEWDvTNWcBHoZdHcGq7l
	 veGVTF7Tb2fQzTP9jaM2oX0eAXzZxYX2zo2pB3KamINebtIo2okp0r+9AVPfLxFqbKuXI
	 fQjT5BNa6dmPwjmz2FUV1NuHirtbBIOxvkno7VtZ273aZ3WReSCJLVxxOhxRbOhv2xiz/
	 kJccfk5GN3/AYkaSpD+VFpzJ+3ueHV+vPMEFolMZ46oFJmYcT3ZzTx73UWKXKtUHBRcH/
	 Au7qINoEvEvFGtcPSqaWR1pTH0SvDeeOjB8m/uMqtk5zEI/nifeFdQr4u9tVho85sWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msweet.org;
	spf=pass smtp.mailfrom=msweet.org;
	dkim=pass header.d=msweet.org header.i=@msweet.org header.a=rsa-sha256 header.s=default header.b=d90EH1Hh;
	arc=none smtp.remote-ip=173.255.209.91
Received: from mail.msweet.org (mail.msweet.org [173.255.209.91])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BE0606A31E
	for <printing-architecture@lists.linux.dev>; Fri, 27 Nov 2026 15:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BE0606A31E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msweet.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msweet.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=msweet.org header.i=@msweet.org header.a=rsa-sha256 header.s=default header.b=d90EH1Hh
Received: from smtpclient.apple (cbl-66-186-76-47.vianet.ca [66.186.76.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mail.msweet.org (Postfix) with ESMTPSA id 645498247A;
	Fri, 27 Nov 2026 15:46:49 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.msweet.org 645498247A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=msweet.org;
	s=default; t=1795794409;
	bh=5lh6ZfAdKdiafxwQngCGIvYLn1Qao9HXy+qWlHAxH2M=;
	h=From:Date:Subject:To:From;
	b=d90EH1HhM0CIH8R6Esa9II0hSX1DEYk0HRZCTumjM1PRP42hO/Xb1JOgF7B2Q1vwM
	 M7dfCDgalF9KnSoxsTv3+LkfpvvMihQDr9qnWbSz4LJcib4rFChcJL8+lIyDmdZNxQ
	 Lbwjbi28837ismoCNjKmNZD/Em8XgSSNZEwz9GRI=
From: Michael Sweet <msweet@msweet.org>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: printing-architecture@lists.linux.dev
List-Id: <printing-architecture.lists.linux.dev>
List-Post: <mailto:printing-architecture@lists.linux.dev>
List-Help: <mailto:printing-architecture+help@lists.linux.dev>
List-Subscribe: <mailto:printing-architecture+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printing-architecture+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printing-architecture+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60\))
Date: Fri, 27 Nov 2026 10:46:38 -0500
Subject: libcups v3.0.5
Message-Id: <DD5EC31E-E9FC-4B59-B0E1-4790091B8B21@msweet.org>
To: OpenPrinting <printing-architecture@lists.linux.dev>
X-Mailer: Apple Mail (2.3901.300.60)

All,

libcups v3.0.5 is a bug fix release:

    https://github.com/OpenPrinting/libcups/releases/tag/v3.0.5

Changes include:

- SECURITY-4.3: The IPP parser workaround for broken out-of-band values =
could yield NULL string pointers that later caused a crash =
(GHSA-x75c-fjjg-wmmp)
- Updated the HTTP parser to strip trailing whitespace in header values, =
reject unknown transfer encodings (Issue #208)
- Updated the HTTP parser to skip trailer headers and chunk extensions =
(Issue #211)
- Updated `cupsGetCrentialsTrust` validation of site certificates (Issue =
#213)
- Updated the HTTP parser to validate Content-Length values (Issue #219)
- Updated the IPP file and message parsers to use the same nesting limit =
(Issue #222)
- Fixed `ipptransform` annotation support (Issue #71)
- Fixed `httpAddrListen` error handling on Windows (Issue #210)
- Fixed an `ippfind` quoting issue on Windows (Issue #212)
- Fixed issue with subjectAltName matching with OpenSSL (Issue #214)
- Fixed management of name/textWithLanguage language identifiers (Issue =
#215, Issue #230)
- Fixed a page counting issue in `ipptransform` (Issue #216)
- Fixed error handling in `cupsJWTMakePrivateKey` and =
`cupsOAuthMakeBase64Random` when generating random data (Issue #217)
- Fixed a race condition with `cupsThreadCreate` on Windows (Issue #218)
- Fixed a DNS-SD unquoting issue when enumerating destinations (Issue =
#224)
- Fixed Host: validation of IP addresses in `ippeveprinter` (Issue #225)
- Fixed validation of CSRs (Issue #227)
- Fixed a potential TXT record overflow in the Windows version of =
`cupsDNSSDServiceAdd` (Issue #228)
- Fixed potential spool directory issues in `ippeveprinter` (Issue #231)
- Fixed certificate memory leak in OpenSSL code (Issue #233)
- Fixed SYSTEM crypto options for GNU TLS (Issue #234)
- Fixed a memory leak on HTTP connections if the content coding for the =
current request or response is interrupted.

Enjoy!

________________________
Michael Sweet

