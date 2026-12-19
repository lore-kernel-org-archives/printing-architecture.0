Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684048;
	b=WdJuWkYEmadAY4vSx0GJcnsQE4xxZ4202qq3gu1NwAoRPDgscjWR0c/DuLTSMjLxL8yg
	 d48vgBmptKJfMixDydnNmsFVg567/pcOYF063o4yKVf5huEBYnsyPbW/FVewLnRCxIdo2
	 3C7PbQLVSyCDBqaOsiPlKJcgxudxvoHdA5OAVUuf8oJ5AeuzuS8vYXdV+2exCmohx74Zg
	 u9NhlGgqYFvH7X8pcsN/Ai+BFe5fqByQVJQYXJ9v2rgCt0kNk83CXiVSyKxbB7ey6LkQO
	 JGzKNPpsNnIJFOXVXBFjTsTJ6U31xSHEBbV4C47L53+NWcbCxC4ydNX/Ec7Evsg+xRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Content-Language:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=wr0Rujd0/0NJZCLxRMR0oMAj+08GU2qpzQawWktMTTc=;
	b=M9rSEXQ9brGdV8vmkW2qDYnt1SBr8C3MWpiU1ddClj0lfygGmUe65V15zQG5SAYU18N6
	 MlTYtT/5paWBN/n/rRfC3njt+rZRF3wAx3zG88r+bMLr7PEgRRaj4uFkCBYdia8XFQS4c
	 Cw/eVhQMkOeJD7VcWP+UqucWwnnaPAz4+J9kPHZLOvsvCfYB3VcuMynfS9nXV0WvmW/0r
	 pBvKuXzkvxaNtH8hZz92qhQ1uqYZGND6a4Etx4DqSXI3mZAFYiHvehXGxB+PCanySx2UF
	 pHab0Dj2o9vd2gpjTHeNZbzBG3L+SPPXj5Jl0DXcGjeDujVulWGLegeaQNkJLcNFbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=apevzner.com;
	spf=pass smtp.mailfrom=apevzner.com;
	dkim=pass header.d=apevzner.com header.i=@apevzner.com header.a=rsa-sha256 header.s=google header.b=UsqK6kPw;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A50C606A32F
	for <printing-architecture@lists.linux.dev>; Sat, 19 Dec 2026 12:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A50C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=apevzner.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=apevzner.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=apevzner.com header.i=@apevzner.com header.a=rsa-sha256 header.s=google header.b=UsqK6kPw
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so2724782e87.0
        for <printing-architecture@lists.linux.dev>; Sat, 19 Dec 2026 04:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=apevzner.com; s=google; t=1797684045; x=1798288845; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:subject:from
         :content-language:to:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wr0Rujd0/0NJZCLxRMR0oMAj+08GU2qpzQawWktMTTc=;
        b=UsqK6kPw4aKFrvb5NzQVC8Ah24vdEypigbSgSxzmmvOal81/SJ0TDUkvCU470tx/AM
         fsaRLaw4op1Wl1oX5XamyufTWsNaj5vLY9J+G2j7VmmK0T2z60XyhErfql8lHKCjhrQA
         DPG0BoBKQ+X9QVjNc4EsT252uGULJvCj/LmSBpGZ88QKH+Vd8/iEhuRZxNHs7eqJFv+E
         cDLRiezqahqpkkLToiYMSUPKqVYnpomHZdC8Zt5AhVWON5wx5PU5Xhear3iE5i2CvbEl
         HdvrmQWgDWFf9HIMrYDRYM+Il/1TcHDG2yZJojYEyoeGHsyBwLwY7EEDDV/+s3Gy4X4L
         JCtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797684045; x=1798288845;
        h=content-transfer-encoding:content-type:subject:from
         :content-language:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr0Rujd0/0NJZCLxRMR0oMAj+08GU2qpzQawWktMTTc=;
        b=P6i62xTf469UlyRsetzaxSwXdnfb/a8hW0F0bM0rcV71jmIl0DBomG3hOPFSK9mj9I
         5s6OnlaBrWir/MQkB1cHauu10ypo7PDCYL1Bnk7XFYc2Wa5bAzUaJXcPszDnmGnm/YnW
         c6m5ZI5kqNGhsSHwBeaMF/PIh4TeEGwWbfAMdcutKPaEi2nA3vZjWJ1yfJJ8nYJxruRs
         xgoW8XNeAd8dXBPshOiyVVAtOrHrGH1FLWnNxf9SWmYvVq+3ma+Ur2mSAHKV18pcAu8x
         1j1eViN035ePrNnbHH2NPqcR80z59juj883Rs2y+pNr3yXVDgoaTnrM/lkOvA6DWwSpe
         spgA==
X-Gm-Message-State: AB4q+uFd5z9JGJtgTcnbMSbwJ/KkNhyLud9QthArbganloXvY0+6GdG3
	uUo8hPO6W40wuLSxG1oKlqzhsbwfg+56qneLflDKPGHbHrb1YOo5FAQck01IQ9DjcsmOEhEyRA3
	PR9fHAwhJwg==
X-Gm-Gg: AZFdTZeZEoGVFgPqHgP6BF1+L8Goxe1qHtI6FOJi1EXr1eBPLO6HvKUhntoXOu0B/VE
	eDecr/6cHV3aLw5zwaAh3pQ8NFrKxOyw5T7RFqyiLYr1gR4taJncRGeUu/eYAUReWmy9YEwxE2G
	FVPOfnq5SQE/R4D9ouu39e5I007TQnw3K9VXc6N/Gqqt+MiqRBk/nqnSt5MzHzP1W3x6yZBnlsw
	Lv9yTvxNGDd2QjuKqZLmG+xXGgqC23O1bz54HaEs2/7mE42h8l+y2qShRRj3OE9RjjquWFt/Qz3
	zgDZ9lG4KFiTqhhQQUSWoS6qiXtyeyxFFrHTixOfbq6473GB+3oN0oYvPu1Cr94M/Vb3kA0KX9s
	C2q3AEq+tEgWw1WurWbXVJv2eMVUm+BKdoguaaorRTL+ttm30CdkFCBhrskXA9Z0eGWBZhUWc/L
	kiO0bpmQkuKkqV6oKjx0rbf1Mr8ltUG8ux4k4Omaaajku0cYPpeoKVv5br+sfqJoGqMEDrIF94R
	ew0hLUudgtrzQ+fsNfRvArlQqkWpxYiYGscrFxSo9yVwU7McZYRGJKSPdaw7GbxTKLPtAqYT1mp
	nzRmQrCGc4rLyA5c9TRHG3BSE/RRQopkNWCvhKufDNeAh0oyYKayFKvvymbRp5O5nn7N9vI0iOc
	9
X-Received: by 2002:a05:6512:ad2:b0:5c3:9ff0:cf73 with SMTP id 2adb3069b0e04-5c580a31dcdmr274032e87.20.1797684044979;
        Sat, 19 Dec 2026 04:40:44 -0800 (PST)
Received: from [192.168.0.6] ([46.188.9.40])
        by smtp.googlemail.com with ESMTPSA id 2adb3069b0e04-5c57e8d67d4sm338372e87.10.2026.12.19.04.40.44
        for <printing-architecture@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 04:40:44 -0800 (PST)
Message-ID: <fea157a2-5ab4-4c4c-b965-e54af99ce070@apevzner.com>
Date: Sat, 19 Dec 2026 15:40:43 +0300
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
Content-Language: en-US
From: Alexander Pevzner <pzz@apevzner.com>
Subject: goipp 1.3.0 released
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I'm pleased to announce the release of goipp 1.3.0.

What's new:

New features:

- Added GoString() methods for Tag, Op, and Status, providing symbolic 
representations for debugging and %#v formatting.
- Added Tag.Limits() to expose value limits associated with IPP tags.
- Added the TaggedValue type, replacing an anonymous structure 
previously used to represent tagged values.

Improvements:

- Improved formatting of Binary and String values with fmt.Printf and 
related functions. Valid UTF-8 strings are now displayed as readable 
text whenever possible, rather than as hexadecimal dumps. This makes IPP 
message dumps much easier to read, particularly in logs produced by 
ipp-usb, go-mfp, and other tools.
   - %s and %v automatically distinguish text from binary data.
   - %x and %X provide hexadecimal formatting.
   - %q provides quoted, escaped output.
- Binary.String() now automatically selects between text and hexadecimal 
representations.
- ValueEqual() now considers String and Bytes values equal when they 
contain identical byte sequences.
- Relaxed type checking in the message encoder to allow implicit 
conversions between Binary and String values where appropriate.

Bug fixes and robustness:

- Fixed encoding error handling: write errors are now properly 
propagated instead of potentially being silently discarded.
- Fixed decoding of Time values with large UTC offsets. The decoder now 
accepts offsets up to UTC+14, consistent with CUPS.
- Limited collection nesting depth during decoding to prevent stack 
exhaustion caused by excessively deeply nested or maliciously crafted 
IPP messages.

Enjoy!

-- 

	Wishes, Alexander Pevzner (pzz@apevzner.com)

