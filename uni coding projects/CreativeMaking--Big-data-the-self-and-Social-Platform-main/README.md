# Beach Bot

For this unit, I wanted to explore making a Twitter bot. The premise for this Twitter bot is a bot that creates little beaches with emojis every 30 minutes 
[link to beach bot](https://twitter.com/BeachBot007)

## Idea
Some ideas I had for a Twitter bot before settling on the beach bot included a fortune teller bot and a cat bot that tweeted cute images of cats. However, I settled on using emojis since I enjoyed the idea of generating tiny landscapes with emojis. Emojis are also a big part of internet culture so I thought it would be cool to use them within this project.

Various emoji bots mainly inspired me. Some include 
- [Tiny Seas](https://botwiki.org/bot/tiny_seas/)
- [Tiny treelines](https://botwiki.org/bot/tiny_treelines/)
- [Tiny CityScapes](https://botwiki.org/bot/tiny_cityscapes/)

## Development 
I first started by creating a Twitter developer account, where I was able to access the keys and tokens needed to activate my bot. Once this was done, I started to try to figure out how to get the output of the beach bot to hopefully look like this ! ![idea (5)](https://git.arts.ac.uk/storage/user/103/files/716bd4e7-da03-4d63-8f88-8403ce53bb16)

To use emojis within python I used the emoji library. Once I did this I started by testing out the library. At first, the output looked like this,

![idea (6) (1)](https://git.arts.ac.uk/storage/user/103/files/b1c88b18-cdee-4f30-96b2-7ae70d37bb5d)

was not sure as to why the output looked like this but after some research I reaslised a piece of code was missing

`(emoji.emojize(sky, use_aliases=True))` this code coverts strings to emojis.

The emojis I wanted to use within the beaches were put into different lists for example a list for the sky and a list for beach objects and used random to randomize some elements in this case it was the sky, this was the output of my first attempt
![idea (10) (1)](https://git.arts.ac.uk/storage/user/103/files/7b5c2a49-ebfe-4e24-a52f-0d0fc95dd1dc)

It was challenging figuring out how to get different elements onto different lines however a solution I came up with that happen to work well was just using a combination of `/n` and whitespaces within update status. This worked well producing the followings.
![idea (9)](https://git.arts.ac.uk/storage/user/103/files/5772c184-7b47-4350-9819-aebb1f3d7fe4)

 Some more ideas I was not able to implement included having beachbot respond to a specific # thus creating little beaches for users 
 
## Errors
some errors that did occur a couple of times, Including 
TweepError: [{'code': 187, 'message': 'Status is a duplicate. '}]                                                    
This error appeared when the program would create the same output twice, the best way to prevent this error from occurring was to add a bit more options within the emoji list, to create more variations within the output. 
 
 

