Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739664;
	b=WLt/boaKtbgDgX9GanMcd21jK4NpmH/eaMZariyOYXu4TaHO6RcqcnR8mup7p2S3768I
	 FCAh1AXeqPF+gL8/CxrJ2E6s5qhBSsiOZ21wgMYmZpdjyn45K6cnpLDAx5LO3O4yVHuq8
	 /qP2AZcmNnGfEGY2C2SGYNjsjFLVomOrmTgKMIQXyNPuU9I+zeQjw7PuK4vD2dhBcSZPO
	 8xMpb/BRg7ovGRad+Vxn+7rK3lja5bDmKVxxoPU/Eo/mVGFy/8cuR4fpn55B2w85Yt9y0
	 r7aGjSka54qKlO7JFHHGqnLFvQoYd6cuwYU69Sw5JXAghb6dKtKdy2rmIfdRHHpbfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739664;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:To:From:Subject:Autocrypt:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=vVgZEOUNmhmLcWMSb20ZRWyhtj4TmV56jJKD2YKfDA0=;
	b=F3JokvQfFoeky1TL9F8FpWEeuh7EXW9p5LL+w9XpB94SmEYAi2eE4LnO9jNS8e0wVU4t
	 bhOLTa3CvzPvqu3kQ/BARMM4u9eMClRMWCkyDr+tQuH6L6pjuiU1nLZz1zxI8b2Ze/sFQ
	 zAmamBcm3vbqyjQS0DFrLeiui1tf6SaDolyvQEm7UYxQ7rVrNOuTxkRx27Zblbgj1eDV4
	 jtZwBIcXav+e3Ui3MPc1vDqWK0o5Q5sBbhrmO/Q2aQSQdGUrh+cKpz6inK8IfgSgkBCo/
	 mIOBMxlZx1pjesLMqYFz4VaiPjq3IW5Wwlh2LhxdPKj9tdXGr18ICdING6Zj8zR4ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hjm6Uv10;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD3A606A33E
	for <printing-architecture@lists.linux.dev>; Tue,  8 Dec 2026 14:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD3A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hjm6Uv10
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796739662;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=vVgZEOUNmhmLcWMSb20ZRWyhtj4TmV56jJKD2YKfDA0=;
	b=Hjm6Uv10YBY0pUbhUBYki6U7x5rQmt9A82EPQyNpAhh2x3RTSL79mCTU5L+QUQYSXcFuSw
	DWku1ha6ONU/QRm/wPiEdiYEcnShNYgrjZRGgGGnmh8TNhts1+xfIiniADydjGscK6Rdi5
	VgfqiXd8fnmjzjOoKKkRveUQuPMWSfc=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-166-J7n30tyMPae89WJ5vpED8A-1; Tue, 8 Dec 2026 14:21:00 +0000
X-MC-Unique: J7n30tyMPae89WJ5vpED8A-1
X-Mimecast-MFC-AGG-ID: J7n30tyMPae89WJ5vpED8A_1796739659
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb680f0ac4so31116075e9.0
        for <printing-architecture@lists.linux.dev>; Tue, 08 Dec 2026 06:21:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739659; x=1797344459;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVgZEOUNmhmLcWMSb20ZRWyhtj4TmV56jJKD2YKfDA0=;
        b=JH2to1Gje406CDuG1VmCA4FePxYzbUlFw6Dh8F+GMaemek52bGEOgS1H8XGEBj7dJp
         IW32rCRSDK08bE4ClOAZtSMq5mxzYjGegHs50w/fQ5+RqthhUHjApDcT7TOw16uNFwPD
         Xuu+IHBltd0yvPLT7AffdMRsEr8Yl/kfO3Is/ot5CYh2CtbSlPHgl6JQdS6i0Tcj0V0h
         Plbt+Axxi5jHsJshvMrL8dUAdmZUgW3ucfdgVnqLDNKpBOgvmP9TfbQS2GCiO3mL5b+C
         Y3yeOWgl2r4cYaIxLFLQHJ22bM1BDHYATcODnJ5rtRx7A08GiNibKF3gbMWayKjDFrxN
         t8Iw==
X-Gm-Message-State: APuU4Z/ZAN4e78aOqFaiiAy8qO/h2mmJyV+Mqbr09UNRi3xYRXbNnE+3
	CimnhdwcJAYZXyn2IenTm9LcOQB7nQhVPEcVaVJ5+SdBC1g0yi796hWWZ7sQFIrv9WkUtBwBfna
	FxBF2JHqbB6jAbGsG2tGVFTaZNUknawkNviadHPTEwDh0ec6jpFbdUrP0VxNqROZRmZSlKTNcq6
	j7ZJl0tzWkURfAxgC6qLYJFv1+hkjOUPEkOS8tvYAcsXMnmER0xNs9Vs9D8n9e
X-Gm-Gg: AZFdTZco/b+sIXIzT92Vz6a9kyb/Pa+8h3NkoXSVSVEkGnxW1yn15MKNnVpNGwPiMx2
	MswH29mep2Tl9og59Q71ePlFYtryLUoEW0GMZht39WNWgC9M5obUqWzrwJQtTaSPEYeFYjFRxlH
	5wNA5snLOpummi4KA2fxP0Kr004BIj+SGzmnAVCGGWMnw0anYjyTN5WF6BIuSTb6gBfMUoHACLO
	7/Ue8QizSZ6bzn33jORahpMWlBJaIXV/Evzyb/vvRXudV0NJJun9P6TMAPKpOu0zUUT0YRhMXPY
	hyrb8nkp3eWyj4W2kSQzqdXe/iT2dgjyU4msCF01j4KrhYDF8IRfXfqe03UwbT20JKDUis6vleM
	mSO0sPbW/FhMIbVHKX9V7KqjUqpge6dZH47Q=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr309840815e9.26.1796739659089;
        Tue, 08 Dec 2026 06:20:59 -0800 (PST)
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr309840095e9.26.1796739658720;
        Tue, 08 Dec 2026 06:20:58 -0800 (PST)
Received: from [10.43.3.35] ([213.175.46.86])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm63002995e9.3.2026.12.08.06.20.58
        for <printing-architecture@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:20:58 -0800 (PST)
Message-ID: <3546e87d-fc84-42c1-a898-1083bc8ae056@redhat.com>
Date: Tue, 8 Dec 2026 15:20:57 +0100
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
To: OpenPrinting <printing-architecture@lists.linux.dev>
From: Zdenek Dohnal <zdohnal@redhat.com>
Subject: CUPS 2.4.21 is released!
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
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hzeNPgEBYQmdmpA_vIL89Q0Z_H7jCE1fgUH8Hhvluno_1796739659
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi all!

CUPS 2.4.21 provides security fixes with assigned CVE ids:

Assigned CVE ids:
- CVE-2026-118978, CVE-2026-107885, CVE-2026-107885

and many security advisories and bug fix - more details in CHANGES.md.

Enjoy!

-- 
Zdenek Dohnal
Senior Software Engineer
Red Hat, BRQ-TPBC

