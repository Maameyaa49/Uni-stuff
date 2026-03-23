# Beach Bot

For this unit, I wanted to explore creating a Twitter bot. The goal for this Twitter bot is to create beach landscapes created using emojis every 30 mins.
[link to beach bot](https://twitter.com/BeachBot007)

## Idea
The following are a few ideas I had for a Twitter bot before settling on the beach bot. This includes a fortune-teller bot and a cat bot that tweeted images of cats. However, I settled on using emojis since I enjoyed the visual aspect of creating tiny landscapes with emojis.

Emoji bots that inspired me:
- [Tiny Seas](https://botwiki.org/bot/tiny_seas/)
- [Tiny treelines](https://botwiki.org/bot/tiny_treelines/)
- [Tiny CityScapes](https://botwiki.org/bot/tiny_cityscapes/)

## Development 
I first created a Twitter developer account, which gave me the keys and tokens needed to activate my bot. Once this was done, I tried to figure out how the output of the beach bot could look like this! ![idea (5)](https://git.arts.ac.uk/storage/user/103/files/716bd4e7-da03-4d63-8f88-8403ce53bb16)

To use emojis within Python, I used the emoji library. Once I did this, I started testing out the library. At first, the output looked like this,

![idea (6) (1)](https://git.arts.ac.uk/storage/user/103/files/b1c88b18-cdee-4f30-96b2-7ae70d37bb5d)
I was not sure why the output looked like this, but after some research, I realised a piece of code was missing.

`(emoji.emojize(sky, use_aliases=True))` this code coverts strings to emojis.

The emojis I wanted to use within the beaches were put into different lists, for example, a list for the sky and a list for beach objects and used random to randomise some elements. In this case, it was the sky; this was the output of my first attempt
![idea (10) (1)](https://git.arts.ac.uk/storage/user/103/files/7b5c2a49-ebfe-4e24-a52f-0d0fc95dd1dc)

It was challenging figuring out how to get different elements onto different lines; however, a solution I came up with that happened to work well was just using a combination of `/n` and whitespaces within update status. This worked well, producing the following.
![idea (9)](https://git.arts.ac.uk/storage/user/103/files/5772c184-7b47-4350-9819-aebb1f3d7fe4)

 Some more ideas I was not able to implement included having Beachbot respond to a specific #, thus creating little beaches for users 
 
## Errors
Some errors that did occur a couple of times, including 
TweepError: [{'code': 187, 'message': 'Status is a duplicate. '}]                                                    
This error appeared when the program would create the same output twice. The best way to prevent this error from occurring was to add a few more options within the emoji list to create more variations within the output. 
 
 

