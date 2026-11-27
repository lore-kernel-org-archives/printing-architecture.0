Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.255.209.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795795206;
	b=MrToUs+3hg4/UHXlkeyl2yq5YjFBedmFa5X7/JzgAkEyigfZtqKtx2rap+/cfjNx2gKL
	 6Xv9bFm+eDUPIGRGm417wwADuSmMaRvuf+AG3x3kBt7hwf2kt/8XANJUlyUVbkbpkP52A
	 Q0bm+UBhMrbqpKByVDw2AEpDnwtG8GyBA4ZnasBfuzkWfB+wvrxlm587WbTc4jW8BYBhq
	 QZJulJjzxIA9kabWcKPgGO02hOoIktZALOOWenXXqc35SlEW7f5qKL8ybqoYFKAOjXyq1
	 xpNj+PMyrbVRBpJVxrA3RsIV+P8hql5bjuuosG58LnUUYEwavQonRFPMFAEijpg3P5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795795206;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Date:Subject:Message-Id:To:
	 X-Mailer;
	bh=8MOkHKdaAJNht3R2z2OuZNj/0ApRymaNpLyNtzx7nPg=;
	b=bDIMjDiX51faWoho9IjuYH2ixrOiE6IYgFQh+W4Xs+9Vo14yGX4XzGxzufz+wITQg49T
	 Vp40Se7917TaFTafG7JpOym6eE/RcbAvP3afAi8jEi/k8wmqylwjN7DnssJwMX5Dum3us
	 7u8AYfsX4tvYJKsQRlYEcC7tpZa/P85fD4LZOAYzJwoXWXZGcaZENEvs4Cd4l14pjdVoJ
	 XzHJLfQzcPdc2Ec9aRLPBTgYsJlH1Yqk6f5NQHxfKsxl29Mw1vLcdpT2O0gW7QoxnL0Ih
	 12fxduOrvndkh5MBhjIMUDAL+PM5AZztmCgwY0yK/7tQbUP8XbWdRlrh8h8/C7c/rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msweet.org;
	spf=pass smtp.mailfrom=msweet.org;
	dkim=pass header.d=msweet.org header.i=@msweet.org header.a=rsa-sha256 header.s=default header.b=F5Y2U5yq;
	arc=none smtp.remote-ip=173.255.209.91
Received: from mail.msweet.org (mail.msweet.org [173.255.209.91])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F07606A321
	for <printing-architecture@lists.linux.dev>; Fri, 27 Nov 2026 16:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msweet.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msweet.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=msweet.org header.i=@msweet.org header.a=rsa-sha256 header.s=default header.b=F5Y2U5yq
Received: from smtpclient.apple (cbl-66-186-76-47.vianet.ca [66.186.76.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mail.msweet.org (Postfix) with ESMTPSA id 961198247A;
	Fri, 27 Nov 2026 16:00:04 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.msweet.org 961198247A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=msweet.org;
	s=default; t=1795795204;
	bh=YfwxQWEoLs7Tq906QNNXM4Yq8kuWHJm6do6bYIfCwDM=;
	h=From:Date:Subject:To:From;
	b=F5Y2U5yqmeirVA3spEy/ibvrb4bNm50LOBYLT1mCNTR2odAS2CMnHqrNUBEAQSG6H
	 C+dRskOiol/MG8+3nGbIyCufBT80bM869X442m0CTFXA5Op/XBt186lNuMIwvFfiSR
	 TwAJ5eU/8XgV02J0A+/kINtfVOuS3QgSD4zLb+WM=
From: Michael Sweet <msweet@msweet.org>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Mailing-List: printing-architecture@lists.linux.dev
List-Id: <printing-architecture.lists.linux.dev>
List-Post: <mailto:printing-architecture@lists.linux.dev>
List-Help: <mailto:printing-architecture+help@lists.linux.dev>
List-Subscribe: <mailto:printing-architecture+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printing-architecture+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printing-architecture+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60\))
Date: Fri, 27 Nov 2026 10:59:53 -0500
Subject: PDFio v1.6.7
Message-Id: <2EF9BAFC-D34B-4209-AC2C-D0C73471FAFE@msweet.org>
To: OpenPrinting <printing-architecture@lists.linux.dev>
X-Mailer: Apple Mail (2.3901.300.60)

All,

PDFio 1.6.7 is a bug fix release:

    https://github.com/michaelrsweet/pdfio/releases/tag/v1.6.7

Changes include:

- SECURITY-4.0: Fixed PNG tRNS chunk processing (GHSA-556p-f65h-4xv2)
- Fixed copying of null values in arrays and dictionaries (Issue #197)

Enjoy!

________________________
Michael Sweet

