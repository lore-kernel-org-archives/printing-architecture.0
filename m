Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979303;
	b=hOIvwkl9DWbpcja+d/cV7O9BIRkNSYSba5Uhg1SMBqEdvM6YmozXZLaSpD40sUWYo1Y+
	 bT3r5Y78jj9Ap0GNMnrP49fVK4BqAw3GlzXsOf1XuJLYIWtuZHf5xGXRULKV7e2Tlrr9y
	 cde4YXSvAAycUTW5LubC5jvWnfm0kh3pzms3EZrulmLLh2R4uqqYcHCvsMMTMTQIW1QeP
	 jqm9QhdnRoe1y4IPSiQ8uAGTJCuZT43mro4AsDj7Fg0++EJ8TWBvQWCTjySkdNrLyGxTh
	 RsJ3fGYqPoBN1Fh/dt5dS62EvLOK10mHeQPnlu6Z+V8RDvhripv8BdgQba3axPoDNVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QjUrJwZx3eA9YO7XX1r3rOf7v0q4ht24mAOD9aZkVmc=;
	b=VGYB/DI7849jEp+6pIyUOoETzmFL5mVBmqlYSXR5kKiC5q3aa3yM51QoWePUN6kzUEyW
	 R72P+HUdmEZ1luieO2GM8HPgUAKpXbO6OdnGtfbLNfN3blZDxwpHDanKi6Spu9/FZOkVc
	 4Rpa84+Yu95fLYzav1RsCKXLQJMJQoV6FouDj5J/qUH8EyEBnNjsLve70K5Zr4bHbKKTn
	 /L9XB2+kCX8qGIqynVg6Lhdlu4RylsJc7a9MQaW8GlmC59nWEkE4b4Ybkv3ut8w/u1rtP
	 NxLgrSQSKPiW24dBll1/LpOAegw6w8YifYVaQ4vJxjpw2Vso3raDbBWZPY2Z5RizyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEx6V8KA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEBC606A31A
	for <printing-architecture@lists.linux.dev>; Tue, 22 Dec 2026 22:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEx6V8KA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so646746f8f.3
        for <printing-architecture@lists.linux.dev>; Tue, 22 Dec 2026 14:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979301; x=1798584101; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjUrJwZx3eA9YO7XX1r3rOf7v0q4ht24mAOD9aZkVmc=;
        b=uEx6V8KA7f/3MBXDkIHS+a/aEznjl/vcAC9CukIJXXVQK0kWMi2vypxDJ4dqjwOXR+
         rDTLr4QcDTFLxnW7sFc9htdUP0ng5LQGUyuQs0EqFBqzzEhwIHqFvvOcn5z2/YrnOy0K
         hAQJe8zlbDFFHmSG5bSOCJPHNX1HJhU1oJIN0AQ5LlndLK26cr3dgn0/Kx2HQ1s7CBkp
         FU7B+a7W4oIgHDoQ/wafGklzuj9CWNak2VPI+wYFpws2LplUPbGFHi4j7eFvx/aREyq0
         2eIPFVsHH05T0WRy0FGtaK+2pdZqRO0AJSrryJeShRpXN1Nb9mwoUqKekvKai3bEvCQ4
         CPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979301; x=1798584101;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjUrJwZx3eA9YO7XX1r3rOf7v0q4ht24mAOD9aZkVmc=;
        b=hLYB/i1UEByACCZ6N9xKsKwQIss16mZHAj7mfRmSzmqtjaqCPU+CpNgCR7U2IkJWpy
         c4PVKhKYCiRS1rSSaG98//a3Ol9uh3B3oRxuJT81m50S4Se4h+PBKJVyzzfp0RZ0d0RN
         8wxtkkoU4yIAaI1TcIcJFBYhwqMg1KpGJYTWZo3o0zVk+SRifu25AzdezyAGVQwD37AA
         rpPmuTkiQObfMZYsQ0f2wkd1XB0eRum8sWd1HZy9Pow/AJoM/qBVUvWexJM9usDJHdBp
         I7jtUbFVR/sQiBUEs5awD6jK7sGF112XjBwQeUh3ivYq24edPy7Uam37V8k5mCEE0/+/
         F35Q==
X-Forwarded-Encrypted: i=1; AL+hErHUUG+/SaCqFUPj3hM8J5ads6+yzc/3gKR+7EV474yPylq+aT+a6uzQzZZHbsJOLFGsBvMSmd1PwISyiYMiHFV/19iakm8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFA9RVBantIbLvwvwajCzhunYIAQ6b87lPJAWIBO7ND0VH74zez
	4PkRIOcPJAyEruh+kB6grwpvx2BLLaJdNLtuQU3qU0iagnpw2dff1qFgXcbemQ==
X-Gm-Gg: AZFdTZcfdkPC0ZeHpfTK3EQwvL7Dc+Wq582ypAkovQRpWPUwEMogqgEhr/hfdm2F0pA
	wChlYo0z55ARiiENdwY1sn9QWdmpePO8jy/kcg3sURIU5yEFL5VUpv6CaVuwwuh1lpW0oX8cm4n
	HtofC1jhnFl2mOE7nT1iX/CnvygwlJiltylWye2/PE3c4ifnG/7PKItgDh+x/XR2NC//MmyLRhU
	Q8jnsU//O+PFWq27sXrZKBDNzZ8TmUfcLSy7jaGJLcckOe2KcqJCK8YJEe4FcG/TEa39TDwJPIo
	p/fhOTGiK0xa0X2bCbgZG+d6fLLI/7jkhyNhjHRDGdTxQjffG1EMrHIfe602olHfyiDonCmFiKR
	9bIbM8dUaMjM/xpEa3GX5iw7hd1JVR6MfDxFzw3mmfet1k9dBJYFuyS4xxWDMAVDBzfgSrirVTC
	OSuzpW7J2GMhcmhuVV3TtIY/GowT6Gqi6Sve57yyJslitPnpAP1UQs13TzwwVaVXkuOL4JoNrpo
	FuV6GstYxcbnobuJgkhChTjp4SSk+OP4/tNnCAswUy8CnKEGOqt+htdKXfgD8ZW018FhqXpeRgU
	IDZnQ75ijCSrhWIRvR3Rsb2EduJ/bwP60ciqKwOAHnDyyG5D/eIAxn5sIv+sxGw7WRi2S3wv3Mm
	7EHj/uDUqGEA+KRWNAPI74cClZxb56qqtkJTr99NW+cHQAmz87thpJPAv
X-Received: by 2002:a05:6000:2011:b0:4eb:54cc:63c3 with SMTP id ffacd0b85a97d-4f00dc04884mr6609071f8f.24.1797979301213;
        Tue, 22 Dec 2026 14:41:41 -0800 (PST)
Received: from [192.168.68.113] (194-166-215-162.hdsl.highway.telekom.at. [194.166.215.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm22437538f8f.38.2026.12.22.14.41.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 14:41:40 -0800 (PST)
Message-ID: <0cc9b757-b153-40da-9728-d95393b82c6f@gmail.com>
Date: Tue, 22 Dec 2026 23:41:39 +0100
X-Mailing-List: printing-architecture@lists.linux.dev
List-Id: <printing-architecture.lists.linux.dev>
List-Post: <mailto:printing-architecture@lists.linux.dev>
List-Help: <mailto:printing-architecture+help@lists.linux.dev>
List-Subscribe: <mailto:printing-architecture+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printing-architecture+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printing-architecture+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Introduction: Drishtant (Github: Drix10), CUPS/libcupsfilters
 contributor
To: DRIX10 <ggdrishtant@gmail.com>, printing-architecture@lists.linux.dev
References: <CAF=pANyWUPHz=+cnhbuy9_J1_fTswchDH5DD5i0wY=67iLiDRw@mail.gmail.com>
Content-Language: en-US
From: Till Kamppeter <till.kamppeter@gmail.com>
In-Reply-To: <CAF=pANyWUPHz=+cnhbuy9_J1_fTswchDH5DD5i0wY=67iLiDRw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 00:02, DRIX10 wrote:
> Hi team,
> 
> Thanks for merging my recent fixes in libcupsfilters (#511, #517,
> #530, #538, #542) and CUPS (#1911).
>

Thanks a lot for fixing all these bugs.

> I'm Drishtant, a cybersecurity undergrad with some startup experience:
> I led a 14-person team through an acquisition, and have worked on a
> few ventures since.
> 
> While I do plan to apply for Gsoc 2027 with Open Printing,
> I would like to work on any new features if you guys have something planned!
> I would also like to keep working on filters, image inputs which my
> past PRs were about.
> 

You are highly welcome to continue contributing to OpenPrinting and also to 
participate in GSoC.

Did you already find some area in OpenPrinting where you are especially 
interested in?

On libcupsfilters where you have done most of your bug fixes it is mostly about 
a sophisticated CI to assure that it does not come to any regressions in future 
changes.

> Additionally, the Telegram invite link on the contact and contribute
> pages (https://t.me/+RizBbjXz4uU2ZWM1) is not working for me. Could
> you share an updated link?
The link did not change. I actually have no idea why it did not work for you.

Could you do the following:

1. In you privacy settings allow others to add you to group chats
2. Tell me your user name on Telegram, independent whether you succeed to do (1) 
or not.

    Till

