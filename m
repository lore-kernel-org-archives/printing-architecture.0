Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894645;
	b=DxngS4rNRUJecWp7bUhUO6ml4w683NjGNKTDSmyEG2ThOSOjC6W3eau/uHuyYpU4VKcx
	 k0FEO6b746X12R3XC1Gwm5OfJYn105Urjzsm34KvxT4w6tkgh/zhCJdp0pDkjCFzLlt2T
	 CzJnx0/N10JE4VNwRdaAGtZ0Vm0npMxSh+UWV0kmiBBL+8bslxwM4tWhGXWkdLZ/UzJRP
	 HqqmxUfVemza3yQsMb/lfprcEOfNPL/AwG9uYNgXJvjJ+modW3sE/l6UZ4sVrX4BVZO3P
	 tQuF1nMr4oH9hDai+ZOsiGR9mRyGMKoZqxOF2UyWo5OBgB4V863b46qc0PbmQfT4tOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894645;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:References:Autocrypt:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=t2JnlTPh7Dgy1tPJy8+FXnizVEwhtazrTs9kwiArbW8=;
	b=vYZ7jhmCkA5WzlxZsEbqS0oJYlym/3RHJqc0MUHiXu+uzgA8unopI7kuEcvO2UDUDm2W
	 F+5krreRs6fxdhF/uDJFfwQ7gePTxhVxLhgXljlNJevZE3NShmXw5I3cL3l9L8fOxTJ/I
	 66w3Ysk7LJHFVTyvdQF2hp+xSSPWiwrpNYUjexMbMBkT14+0S/UP5k0lxaq2/cr11R31t
	 CKWTEYrDoqk3pVLrx48Pfnnpn4bIVNONlgVq6fT5SyHCsLrOYIgnr6lcSOFBDQH2yrPj4
	 nPjTVnL2IwJyhXxEXPwUgX7+rSyMdFMCFRqUpSOj26sqD/VUzzFxc+9XdaQtOIi3wZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GUY3XnF5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC7760A2624
	for <printing-architecture@lists.linux.dev>; Thu, 10 Dec 2026 09:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC7760A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GUY3XnF5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796894643;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=t2JnlTPh7Dgy1tPJy8+FXnizVEwhtazrTs9kwiArbW8=;
	b=GUY3XnF5RxSo7W/r+puINcQw8DNTTuMloq5AHkqBYOo9RvVOcTH+m+QiZ5GxDZRYL6nOPY
	EhqNl5XgD+W6GNzbXz0cqI727R6WvHvmPBa8XzXtaCiO0cyF+tUCVxMEmJSgdr0wFyj5ZI
	pKPVenNGxZzbQZhjsnhuyhM+AB91Z6s=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-638-3fGDF81XOWS3Ivg0VDPHMw-1; Thu, 10 Dec 2026 09:24:01 +0000
X-MC-Unique: 3fGDF81XOWS3Ivg0VDPHMw-1
X-Mimecast-MFC-AGG-ID: 3fGDF81XOWS3Ivg0VDPHMw_1796894641
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc07bcb7ebso4184845e9.0
        for <printing-architecture@lists.linux.dev>; Thu, 10 Dec 2026 01:24:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894640; x=1797499440;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2JnlTPh7Dgy1tPJy8+FXnizVEwhtazrTs9kwiArbW8=;
        b=FeNKi4rSqHUenrbF3wJLPOh4iE0LOfI4qJd3UGRDsg+ckOuQGg9Vqo6BthtoNpsZSi
         48FBVCjy5FYpw3PiTIZt/4Xi1i84+RzjOMI69UuItUtapBFxMHLdIHYKLgDLrwcjF2Mp
         6kxYTugQsH1UIf6ryCY7rzK0TbzLWTzCRuBp5o7Zwl0AMwBe1Oek5Yfvi1qXz2thg7ov
         6dU6Zi9npUD+XcxIam0gLOaBsbz+b/K4X0umI5UEXWdK4QoHi2mbsrtOPo9KEWk190pB
         0IXDtesjBK8oBODvexc9ezeV/LTwtf1xUU40o6XWrQbSlhz/W4dGf6cT99KRgv5cPtNv
         Cx7g==
X-Gm-Message-State: APuU4Z8Uuzp276/eABKpvQnL8lBkmUSiyjXfLU6YIZxR1r7T517vMFiE
	njhmqe/6zPLeU+/WxXaepahHpOwoX/n7P+op7uwh6M01Q+cNOxnv1Su8KsO6zQS3Z9bIMol1QZX
	Su9SaDElwRxOd4wcHAtmgbOlCeazC5+5PixR9aTB2EglQM3mDPbEae3YORCeoOJl2Vhfz+XyA9z
	82hQfddARIZhCgtlV3YLRlRMZ90tfIjg5UJN4NnmAow/8hQBAiorxTSwrt95Sr
X-Gm-Gg: AZFdTZd/DMQUKtldCogIxSeCSeV9KatyukV0l3WxH4wdTE9Kj7Kpspdz5twGeBG6eZj
	PVLO/HNRHV/MtkdCOpbQOLCsKIt5duAEhlNZ0f9PJMqSmWrzsMLkCzdEFEctstmLyxFfUV14YAs
	zbA3nDW2C2H8Ri21RCn0dbToRHEGblgCyS+HTIIl/wkTg/9d3rB2kPPMEOu03VTMROYUY4lRxHO
	ioVyVKEpsnCP6veeFrs545zhV9LY6/cLZ19lGfmqHUW0r7fDyzeiPHpaTnU8Ktm92VQvKMdAUI2
	hzAnu3o5fFaHieESmLk2TAtK4+ikisnJVoYFlrLSZfd1U/1rDNeqdkVsKe89F62rDwAo8ELJh/j
	iZk+6B6u3yQlij+a0sHBmTjlf9GzDbXnVXjem
X-Received: by 2002:a05:600c:3b05:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc1aec993emr28619575e9.14.1796894640667;
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
X-Received: by 2002:a05:600c:3b05:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc1aec993emr28619245e9.14.1796894640283;
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
Received: from [10.43.3.35] ([213.175.37.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a975066sm44202165e9.1.2026.12.10.01.23.58
        for <printing-architecture@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:23:58 -0800 (PST)
Message-ID: <171630c2-da78-459f-876d-31ae6b3ce376@redhat.com>
Date: Thu, 10 Dec 2026 10:23:58 +0100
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
Subject: Re: CUPS 2.4.21 is released!
From: Zdenek Dohnal <zdohnal@redhat.com>
To: OpenPrinting <printing-architecture@lists.linux.dev>
References: <3546e87d-fc84-42c1-a898-1083bc8ae056@redhat.com>
Autocrypt: addr=zdohnal@redhat.com; keydata=
 xjMEYfKEjRYJKwYBBAHaRw8BAQdAJggn9NALyWqrgrFGPJ9RvPb7wYbskxKRKQcLv+8HpbrN
 QVpkZW5layBEb2huYWwgKFRoZSBvbGQgNEQ0MjI3RDcga2V5IHJldm9rZWQpIDx6ZG9obmFs
 QHJlZGhhdC5jb20+wpQEExYKADwWIQRwgqClCi6SZA84gODkUi3MmyRv9wUCYfKEjQIbAwUL
 CQgHAgMiAgEGFQoJCAsCBBYCAwECHgcCF4AACgkQ5FItzJskb/fbUQEAm6R78JoZSIOpu68g
 tUUp1qbfDdsfoQkbdyfws/myB6gA/A6/9QiIk50DNCmBTisZk5CFP51YNvwnyxafmE3cDn8G
 zjgEYfKEjRIKKwYBBAGXVQEFAQEHQF6Qgj5UQqUdvqvnDqygQ6Vm59nRGHbPVDTwendtM5cC
 AwEIB8J4BBgWCgAgFiEEcIKgpQoukmQPOIDg5FItzJskb/cFAmHyhI0CGwwACgkQ5FItzJsk
 b/e2CwD/SyRi/I5Il5XY5VXEL/eBsnNvvtaO0T10V4/vBMiDb+sBAK3YmRl6WStfRiEvMXQv
 OhMT+sEjx6ufQXkuPeXHvrgK
In-Reply-To: <3546e87d-fc84-42c1-a898-1083bc8ae056@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0_H_o2UaRB3dCbbEsbx8kYz67pvVtW01t-ZY3SrkyhM_1796894641
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I'm sorry for copy error - the third CVE id is CVE-2026-107655 .


Zdenek

On 12/8/26 15:20, Zdenek Dohnal wrote:
> Hi all!
>
> CUPS 2.4.21 provides security fixes with assigned CVE ids:
>
> Assigned CVE ids:
> - CVE-2026-118978, CVE-2026-107885, CVE-2026-107885
>
> and many security advisories and bug fix - more details in CHANGES.md.
>
> Enjoy!
>
-- 
Zdenek Dohnal
Senior Software Engineer
Red Hat, BRQ-TPBC

