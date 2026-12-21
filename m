Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797831738;
	b=mxy9IjO0I1neqcFMPkYtwK9cOsUudM6JTP/5ASgTGh4iCK5ggTXi+EEcKAwV/r7RdcAw
	 itBW0AEvMZgcRuIXLA1NUcN1VlewjSpU/6qUpsBLESygeQxHzv+8PzRpF3Dxp33ckpRxA
	 TpPE3fe71+oCSVHGAjUOKEKCT622kkZbWC+2YOEQ06vWHmIE7t/ehcyFlufFtNE45kld0
	 qq2IucPP/1ra2Z1IslOWCxCOJOqbT2mp4LiRQ9kpVgFJFNrxL5wkctEf5e+YywUtulpxG
	 ywROhxwg87DLdDKIQPJEVxS9g7egCyt8AtOqa93UfQCy+/Ix0ik2wiaqjFUG9XYQ7aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ZNlC1MUUI1MGjlbqIlCwaeibRTPWfROuBSVKLkm9cs=;
	b=RjGSkPRdkuOH+sAhFJgyi2jl3EnLwoShqFZr1O1ZJyu7+rYpAGh4qvI+emE+74VqI/pd
	 xIfUnRVxSVotgKl1FkIp6YZri3F5/QisV9heRpmHdswD0ryTJfL09ZpH3u2+WykMwif1q
	 lC92A7PAeoTXRa276Q4UEnR/Wp3DF1xDmTEQjopVaaPizDBYPBwU+sODUvqEryzUkyWog
	 nOfXQL2x80bM5XS0xh5cDtqPMUsn54TOpGzly2D70KrzaxZKZQthRlAdb6jyAoCxD1vIF
	 8Uv3EJwvA1GiblPvggGVFIyxNUemhClh7lLeqew4sXV91209Mh1RLhjYggzKyLrVknQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4XCWGWN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40673606A31A
	for <printing-architecture@lists.linux.dev>; Mon, 21 Dec 2026 05:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40673606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4XCWGWN
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552e47aa3so533220266b.3
        for <printing-architecture@lists.linux.dev>; Sun, 20 Dec 2026 21:42:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797831736; cv=none;
        d=google.com; s=arc-20260327;
        b=dbwlnUaxg8h9h6tYuzDyJ25Jtu7cA+UgSwL9x+HmCXQPKCXGte2brUNh47ztTSed8n
         BxjUmEO8mnz34I0HEtOc22CnRLKAvEsMWntcuDKbPj0Nl5A+7Y42ZrfKjtKsBudqHix0
         IwrgDEFWYgbfwlFGeJSIaRZQ01Uc1OEQyPMhzAhIHP6qU6KD8qfS6EbiMvWb8KRm536u
         XM8w5sMHkqJTZQHOeMUW70r3xyHF0qkIZuLIb3A3+y6tG2S6J9UWTws9PyV1TwLijFQA
         M5IXo68OIpMywYB2DlGlialPZrskbWRpJKd4X/9NJFTZDUw5RL7v6H8uojRjdl+hCFlA
         Z+nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=/ZNlC1MUUI1MGjlbqIlCwaeibRTPWfROuBSVKLkm9cs=;
        fh=m4od8JhQ2tHYJn2BKlkxtLRo/12dAAVN3EaHINuco2Y=;
        b=Rx4SPTnuwrQWQ03s1/yz32VvPebaNdXiBBblbIYVReCaI6vah5H/YNGxa/Nd4/aHjm
         gNhScsfkoPZPz1lRNE9ni/ETUBWSqHh5fTsj8fg0qZHJi6WCtHDlbmmXpSmt36EGTGbS
         bnLLDW3mlxB46EH12fhbztTMmLsZ/p9ervPBUDzGR3PeCRmkAbEuVFMtottBNCd6Mdce
         ZfS/XI+x3dBilPdGE0x2f2eHxCzBYtXJRmlQkPmmejptv40JQVNNJgVrqNFz/FnuJ/DO
         Z2pajvveuGv9JTMLb7WKkg2QBexsEkrQ+R6cvcRnoT0ugBbczQLdoKUJNNRLuHJxt5s/
         0Ifw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831736; x=1798436536; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZNlC1MUUI1MGjlbqIlCwaeibRTPWfROuBSVKLkm9cs=;
        b=d4XCWGWNWDwLNZrhK6sSf6mjy8ZQVGzTBdzKentjRORrd9TKRjaN40ERg3E77zHhWG
         m9ytxUcInSP6DK6xgc7hRE/XJaYV6QAjSH49pTTSSEHPvdwNGP17Q36f/GeoIoiVRu5m
         470QCBa3d6lnO24cZPw9d4Pp98Ej9rc3urpdScRm8TNz2QV5hqE/xI95jVsT/9q1jM4B
         a8ki0puObrvtwZg39qKu7GJ0ftcR+2kIjHLs7sn3oN1r2YuxKyJxask+MPd8yxoZTeBZ
         vrBgxu8wXof+m3R+0kdc0dAbtC0uZLRoWmJcIrsXU2aKhVIUHMZS6Xng1C0VX8qkf5kM
         4XRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831736; x=1798436536;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ZNlC1MUUI1MGjlbqIlCwaeibRTPWfROuBSVKLkm9cs=;
        b=TesZhVT7pDcdCJwWATbdazOGJWeAFBx0Ife1jncOklMucf2JSfjf+KnPvX3cHZUAyj
         Ym7cMlmDBazQsFqNnChObn7QsmFClVsLrK+XfGFLvi+MeLMJRUUtkzq8OEoSNa6qKXBv
         AmP+YQcZuFVZYspZHx8fEv2m8ax7++8If9WimvDs+2VEEm0m9rsMmBeZsgHUNZUcWGuy
         zdQe19iDRYGPhfU9oPpQeZXHmd8zRo62dgViQaNYIsuaqX9JDlOrfeCKEKCKA54mzu/f
         5Stwmd7wTAT0ucjqVa1+FW3o2VF8q0/w4l+PJHuLcf+mzZaLZ/bJ99RWNbeRfvapDP4a
         w8vg==
X-Gm-Message-State: AB4q+uHq05wQgVWOXOViZ58ZaqQKxMUbjawHr2AC50H/u9y8vBtxDpuW
	R3Zp7fJB/dXM9hyP2+X7XMsrZlmh2oltV/EAvWxWWCbzno/vF5/hALTQ9joYJpMNRFxnRzikHGx
	QZ30EKSJuHhum379V81+3Qp6UPlJqUagUsLbMLO4=
X-Gm-Gg: AZFdTZcNpfqrCBdLCdRDP0jC0hlTIogn0tYHMr2aMsRMbtgpf2V399MMasQhGBd6O1M
	EZfFW2KjRF4W+2m2i0jj3oLYGU/zPppNR3Bo66lnBJrHBbIIWfrGBn1dm/CQrTwMn98+69gsC7f
	WDjZf748VIEFmDYeG2vgj5DZry1kUIJF6ACkf+D6ozM+Nai8Pwnp+e1hlKLfzAzi59frvgsEwRo
	Zc+9WAd6m53wytY0GsctBT8LHez/EvS7mn5B98MCr1jM28bEQaBEDA15tDnLDYC+Ycg6O5DJK3j
	Uhq0Zy80VGjySLDV1w9+4bLBUfP6XWtfGLbhCZvbN3ijnXxVmiBhRr4gH1Wk77qsSl/eQDE/VEI
	G7B3MvwNFUSbhSwc38Mf7SyRVDA1NFrxUzy26xOsfM027pT/8WgPzQNveQvpdIiwB888+oIjjsW
	+MWqkhFu4noabnQubNJJaHviQlOvH9hg5vbX2jGRezRaMKLBE4R2fOeDnjI4dzKES0I9EzO45oM
	F7T3dUSt7vuAeMEceBBcJVd9QmHwefzp+KD5+g6WqqcU0xwd+h+dTgWb2Y=
X-Received: by 2002:a17:907:a089:b0:c56:81ad:3103 with SMTP id
 a640c23a62f3a-c599c71f839mr278210366b.34.1797831736498; Sun, 20 Dec 2026
 21:42:16 -0800 (PST)
X-Mailing-List: printing-architecture@lists.linux.dev
List-Id: <printing-architecture.lists.linux.dev>
List-Post: <mailto:printing-architecture@lists.linux.dev>
List-Help: <mailto:printing-architecture+help@lists.linux.dev>
List-Subscribe: <mailto:printing-architecture+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printing-architecture+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printing-architecture+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Varun Chauhan <varunchauhan097@gmail.com>
Date: Mon, 21 Dec 2026 11:12:04 +0530
X-Gm-Features: Aa3M54qLwTp3ZZSmedE92ciKVWcLReD19B7b08Fp47iJN1mlzLBemdendKIAGH0
Message-ID: <CAF=b5wNBYcRpw2ZMhHQcXZvFVxUxuaJWmAjBeJ+6Te=gzMVG3g@mail.gmail.com>
Subject: GSoC 2027: Getting started with CUPS
To: printing-architecture@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi OpenPrinting team,

I=E2=80=99m Varun, a computer science student interested in contributing to
CUPS. Do you expect to propose any CUPS projects for GSoC 2027? I=E2=80=99d
like to start contributing either way. Is there a small bug or test
you=E2=80=99d recommend I start with?

Thanks,
Varun
