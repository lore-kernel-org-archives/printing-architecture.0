Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.255.209.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795794544;
	b=aPlM8CdqSFXPDb5ul6WCHEPuCyWDZ9BrYwfncemjNx7KiPsbaRtdXH+jJz4t3MFuTQP/
	 QJsXuFUtoYPHdIEHeC69lF7oa8XuXbmuiyHUTBAQyCNZNvHtLNgP4lwA/ZAntFB6+1ZsN
	 QPjF9XQqHT/fOxDvw4+jJaZbTpJFdoLeo3hZnNOqK66eFASKNcCmK6qI62719hem3EM7M
	 hRRKw4u1tt+jhnI1g6qmByTeKKk202M80U5ew4HxD7I2uPVy3bVBJdMS2iWkD1ACSOBS6
	 oQ2CXVl/A1/suSlaQam16y7BOML2bmS097dpDAkVKPVYzDDqG7gWQCvaJxyHjpBIYkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795794544;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Date:Subject:Message-Id:To:
	 X-Mailer;
	bh=zo7LWgNHI55xwpST3Sv7wF9Ct6NIDVhRHWxjlNGsohA=;
	b=hK9CX+tfHeKKo75tZEU5zkxATfhyKXO1KUWcC9NNWf8FzWEMw50Gt5e3yKMCvUWlt1Zn
	 U1fydwbmQ4TYo8SHeuFhO8TauT8UZz6BP8oWavt8vYfbYg95j45Bs0PCZlvtv0YlBPyc9
	 lgv4bE8Wi3Qtvamnk7Xokdee9syTRDSzOzpDn3bvJvLUuzDFnWhdEGbgoIMPrNdPiKjU8
	 ofzu3bQbG39N01AFgy3HuKhmMyVbKykuh6OdO9eTfSj+DQ2Idfs4EZdl7Bjo78ttSSH9F
	 Zg/VBSpdaLmyOgyJ9l8vnkJ7kzAiFo8w1hEvaDQRbLMsRhkslIVu3rfrW8+qeOI9LvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msweet.org;
	spf=pass smtp.mailfrom=msweet.org;
	dkim=pass header.d=msweet.org header.i=@msweet.org header.a=rsa-sha256 header.s=default header.b=ImeClhBM;
	arc=none smtp.remote-ip=173.255.209.91
Received: from mail.msweet.org (mail.msweet.org [173.255.209.91])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E18606A31C
	for <printing-architecture@lists.linux.dev>; Fri, 27 Nov 2026 15:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E18606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msweet.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msweet.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=msweet.org header.i=@msweet.org header.a=rsa-sha256 header.s=default header.b=ImeClhBM
Received: from smtpclient.apple (cbl-66-186-76-47.vianet.ca [66.186.76.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mail.msweet.org (Postfix) with ESMTPSA id 5987A8247A;
	Fri, 27 Nov 2026 15:49:03 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.msweet.org 5987A8247A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=msweet.org;
	s=default; t=1795794543;
	bh=PEjc5ffLIaOtUlOwrfcUqfPrsbCCIQqAhJyco0sXuqw=;
	h=From:Date:Subject:To:From;
	b=ImeClhBMFXe29e2quZuNv47omqCw2vdSxkn9hARHGyJBAqNkjKvuR28Z2QgiKPZIh
	 O//XUGUcRhFnGHoB9Xob4ikQ+xzdZUI1IBgE6grY4uIw0s1B11BJp/++K/WW8vlrVd
	 XspEk1DfpVR5HXppgshBWpT2qxrz0jB2rCiZJU5M=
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
Date: Fri, 27 Nov 2026 10:48:52 -0500
Subject: PAPPL v1.4.13
Message-Id: <897DFF64-1460-4137-BC5E-58A7F3DB99BE@msweet.org>
To: OpenPrinting <printing-architecture@lists.linux.dev>
X-Mailer: Apple Mail (2.3901.300.60)

All,

PAPPL v1.4.13 is now available for download and is a bug fix release:

    https://github.com/michaelrsweet/pappl/releases/tag/v1.4.13

Changes include:

- SECURITY-4.3: Fixed a bug in Release-Job for jobs without a document =
(GHSA-q2q8-6pq2-j2rp)
- SECURITY-3.1: Fixed a multipart form data parsing bug =
(GHSA-r3w6-72jx-qfpx)
- SECURITY-3.1: Fixed a race condition that allowed a job to be =
processed and freed twice (GHSA-9w48-3pcp-4vhf)
- Added `papplSystemSetHostNameCallback` function to provide an =
alternate way to record host name changes on the local system.
- Added a HTTP timeout for in-progress requests.
- Updated the default "document-format-preferred" value to take into =
account the native driver format (Issue #445)
- Updated to map a `NULL` print group to unauthenticated printing (Issue =
#450)
- Updated Host: header validation to handle more cases.
- Fixed `papplDeviceWrite` which could produce a 0-length write call =
that was problematic for some USB printers (Issue #434)
- Fixed issues with password authentication in the web interface (Issue =
#435)
- Fixed Set-Printer-Attributes for some attributes (Issue #440)
- Fixed a buffering issue in the HTTP monitor for USB gadget printing =
(Issue #440)
- Fixed a SNMP issue for invalid OIDs (Issue #440)
- Fixed document-format validation for Print-Job/Send-Document requests =
(Issue #444)
- Fixed support for `PAPPL_SOPTIONS_WEB_REMOTE` (Issue #447)
- Fixed a potential busy loop in `papplSystemRun` (Issue #449)
- Fixed delayed shutdown while waiting for devices (Issue #451)
- Fixed the default hostname assigned by `papplSystemSetHostName` (Issue =
#452)
- Fixed a crash when running a server in the background on Windows =
(Issue #455)
- Fixed a potential string overrun issue when loading .strings files.
- Fixed non-mDNS hostname support.
- Fixed a compatibility issue with older versions of Android.
- Fixed ECDSA P256 certificate generation with OpenSSL.

Enjoy!

________________________
Michael Sweet

