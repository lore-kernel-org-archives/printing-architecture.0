Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894185;
	b=TFCFVVMFSfCMACfDYCINf3Nbl5xS8QyHjOlDgW4qMjaovdoSdaQny9OMaTSulLnfRaD5
	 CvckTqBcLjl04VSZ237pZhdg23fBw6HBm/O/259McNSUqwSPVEQklrGNTVHdDv078CnDG
	 ax2SovtFRXY82Xy7Xcf3hGVLYR1YeoTwJG7vBIXE6vbG1yzZPQthsHZwk0gmXEqzk4YFR
	 Ch8prCowlBug8kgji5gFUCDhJHjlLtW5BiT88Efp74sHlysNFcAmW9//6hDXK308W2HRy
	 k8pVTmWZoaefubsfpdw9kMUfKE23Nyrvm74DEhEQ4O32UkWjtjeGBL7QyjS5GmROkXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=G8C0TEy/igr1QFEC/r4bjiEWlIjJrQpdB/BvrRIQiUs=;
	b=0wm+0WGq+xOTiiO4evYihQvuTs5nTcm6bt6u7dQrGWh9bj2BeGeU0mu/Kksw66BYlHAT
	 y970kvzRF1W7mcZeUcHz0qPtClvW0/7tsGh8Ci438005dK/bF4MIR6YwElrxqMWbm92wl
	 6EBaF45hLFXwg5l3TFLfpg00v30h5/VDXRnPoafqvZ14BUQgmBY6K3wJn41YNwy1zZ+YN
	 Qjje2cOJWJLVUEK5bMHFqdDjTFVLzWLK79ue9IUn/xlQfH8bP4+dDSsM/8SblFWQnF9FY
	 LxEoHYMmgWmrbteXU/SHA42YJaHnmL6X3vGfgfsJhcO/f6gYAeS+c4z5R2eGhRuD27A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0C+aJl5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF968606A31A
	for <printing-architecture@lists.linux.dev>; Mon, 21 Dec 2026 23:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF968606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0C+aJl5
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so451966c88.1
        for <printing-architecture@lists.linux.dev>; Mon, 21 Dec 2026 15:03:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797894184; cv=none;
        d=google.com; s=arc-20260327;
        b=D93yZPIR01xinWhbDLeVOl/gc40jjJvBGSPZZh8s/EcqfEynuHUtTLXkKFE0/pdNWx
         fjUxCUoKUogLVHWy/mMLn+22apjeeHF9/RRVJX9jRALsN34cxyqEYZnszYbKaPlafG2g
         XiPbUSIjCnRa4fwmkS3hIUoO5yjeK/i8s3i2BvZp548Pf8vGHyhPcYFnlacU1rXNmlWs
         Wsk1cQ+fdaskDari5ToApJJRazB/CauCiqIg8RPS8UPbfboGnh0KkI9oT4CPYMrvTsAp
         cyEc73cTn9p7beMjsjDY441vR/Pmz5eUNo3QfV5SXR+3qijozzgimVOPb+xe3O7l6w7B
         UumA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=G8C0TEy/igr1QFEC/r4bjiEWlIjJrQpdB/BvrRIQiUs=;
        fh=m4od8JhQ2tHYJn2BKlkxtLRo/12dAAVN3EaHINuco2Y=;
        b=rm/IJaN0zgOvQn3yatStnFV/wyIIYZzHb4lTCnVlPNEty4rzCkJUViHXXejxeRnt64
         Q85Fu9F3gCbcY7EX4cg1iV6s5vhg5M4JReaVkkFLELyOeRF8gSJxc6mLCyRpqPrheDE8
         1hrYRKaWPKuBskj2GnPyCL9iQKfnLBEmGo46MGMeWOj2AvOMaqyR9FscAzFq/DSVvLpx
         +5+tDcoZyH4hFas3yH/mA2zF56u8IdBD5Gct2jSQpaOAS1q7RvLGxjITQEjXKHwSBYow
         X3nuSpGlRzFcXlHBHwRIZKbqNH+e8Et8c7Z+3DBZzgJgGPXYkk7Zt2/4sjMFSDwj2kWj
         g8ug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894184; x=1798498984; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G8C0TEy/igr1QFEC/r4bjiEWlIjJrQpdB/BvrRIQiUs=;
        b=B0C+aJl5PfpbpiY8XYmJYmA06G6yVS8V0OvGXgostHtW5v9T0HF7xbtgWS2XiHbMTw
         iQgrPUwNUwEfhqmL5M9VjCbifUP0ZwNPakrRltXI3jDya0LAs28aMyoI9R5GrCctmvGe
         hG+pxWDMq5P9GyEXuwTC5DoiS0b4Ur6+96OoFJzEUK4Mhjg3COTmKw89qFo5h+2hFFUJ
         DV8hhOxdE2Dw8P2K2/+kj4ucHw2vnws5a6JFoY9DzHYcwBIgbsofoe7N+3Vo0TyknoOH
         IfcE3NhZGwKqUnJ7lPoakXi/1lY0L3ctT6i34e7XPoHsEfuZ6JpYCYTMOtR4X01fWT0a
         6iog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894184; x=1798498984;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G8C0TEy/igr1QFEC/r4bjiEWlIjJrQpdB/BvrRIQiUs=;
        b=tHmp33qVeReK2tkGg1L/GUOIpJ/O6A6RpmpksDyQ3H5Mj5N5JcPILR+miimfbCYaXM
         T6udO6doLDdfKi0HuLwwqXOYaVb5b2CAyQPPFD1ZDG7NsihksgR7UWkaf3vEnwC5xYsO
         WlkQ4l9vrceNPvmcpnZX6bIUUPoSGkkk0QGOS1LCfYvG/8k5nQZeG58wl1NQABJDNbMo
         pLj3Xk4xJO1OluNr0W1XqmGRXoaKfyAzEX0q+e8HND+pWJaevDsYraNyhQjd01ZNGOrM
         wENHoQaR4DC3VXuWu6nCIR3fyg1EHMVNl/5OwGSmcaFZQ2oauyyKcGmt2BS0FKw4nrbp
         NGlw==
X-Gm-Message-State: AB4q+uFcCTjGtYAtj9A5pfvti2poVO1jYW/2QVMoDPWEcOvujy/gdMyl
	J6MsQcid+JTgjTIrNXhuG7SJpLWDCzumh3SR1O5q0VuK3sBJ1yXgX71Vewa+tugpQprftPfwy0c
	fQeNGvfMuxe7fC8vV3Rq7bgIEWJaQQQgh+L8FQzzrKA==
X-Gm-Gg: AZFdTZfsgGzvY2QIIcyifSv+Al0dtxE92UtJ24060v52JuW30JvQ9adq0SMwkQwCEmD
	CeT1rrx6K6ODjlTCutKn9T6ecbgW5ODCG4PuaqG8CGeNm9e2U2KjHri638vny0qUudYp+Aea6EY
	KklS8N+QWTvG4dlw3DMK78ogGHEW4BQJkXgd7Os172ArehPFWH/OOQ5rg73OFeJ60CdfJuHWRO0
	3WdqDx+RK+XCR55KTm1HSJER54C2+X39RVr7zYvzPWTgTxV8PMwFY0N3dAHKVTStjOuQjvJXpvd
	VR/Ery/yl7WzHEv6sqD9FVV9Klo0+WytxB1jJdX8dX/Nn6ZqCwo4v71tWVprKKXvZnhCIPqnQwI
	75gvpIWpDQK+1TRAVc36hL+rJcoL56vi/l+tYjIdSebGeJ8d5b4N9Kt2C66C45oqDqWpNOToR76
	D3pGPZ8J7cpGKKGklZ4FMGMBLB1QBZWdrwWhKMklrorRtIdg5dKs3I63UdanzgVTTJUlWBwKwLb
	LTLBD0+Vir+WJhCNjAcD833BTgDNSfKoZBvytVedeL0BUkrr3aHsY6UkC0Xj7SLGrIsTVCZU3KD
	vfhibMBR38hDMO60
X-Received: by 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1c9b741404amr86133c88.6.1797894183184; Mon, 21 Dec 2026
 15:03:03 -0800 (PST)
X-Mailing-List: printing-architecture@lists.linux.dev
List-Id: <printing-architecture.lists.linux.dev>
List-Post: <mailto:printing-architecture@lists.linux.dev>
List-Help: <mailto:printing-architecture+help@lists.linux.dev>
List-Subscribe: <mailto:printing-architecture+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printing-architecture+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printing-architecture+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: DRIX10 <ggdrishtant@gmail.com>
Date: Tue, 22 Dec 2026 04:32:52 +0530
X-Gm-Features: Aa3M54pZuq4KOlQesZk015mFaod4w7ciec2DoB6XqWkjcXthYDy0wBCTht8oYWQ
Message-ID: <CAF=pANyWUPHz=+cnhbuy9_J1_fTswchDH5DD5i0wY=67iLiDRw@mail.gmail.com>
Subject: Introduction: Drishtant (Github: Drix10), CUPS/libcupsfilters contributor
To: printing-architecture@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi team,

Thanks for merging my recent fixes in libcupsfilters (#511, #517,
#530, #538, #542) and CUPS (#1911).

I'm Drishtant, a cybersecurity undergrad with some startup experience:
I led a 14-person team through an acquisition, and have worked on a
few ventures since.

While I do plan to apply for Gsoc 2027 with Open Printing,
I would like to work on any new features if you guys have something planned!
I would also like to keep working on filters, image inputs which my
past PRs were about.

Additionally, the Telegram invite link on the contact and contribute
pages (https://t.me/+RizBbjXz4uU2ZWM1) is not working for me. Could
you share an updated link?

Best,
Drishtant Ghosh (GitHub: Drix10)
