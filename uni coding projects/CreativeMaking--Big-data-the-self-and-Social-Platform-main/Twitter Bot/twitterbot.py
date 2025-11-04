import tweepy 
import emoji
import random
import time 



#keys and tokens
api_key = "hX1sKc4TjbIDdDx8S4AuJXk8P"
api_secret_key = "Lu33BawnzFs8Vf2Tettx4AdQmB25gPb54ntBusVOWIVyNJc1MU"
bearer_token = "AAAAAAAAAAAAAAAAAAAAAC12cgEAAAAAUKGfbH4XqzNGnuNyF2MZobT4IeU%3DppyrNsuO5uxF9qKN8thVFAB3gCiSPGWL5qo7NEKmNDQhXOIkj8"
access_token = "1525768285723185152-Pt6dsPd3P0jrEFPuCnz7vIgPiQ3Udo"
access_secret_token ="pcvfOPRzKXm4Ubf5zxAzSbGurzLRCKIMlaCyh03LxVQS9"

auth = tweepy.OAuthHandler(api_key, api_secret_key)
auth.set_access_token(access_token,access_secret_token)
api = tweepy.API(auth,wait_on_rate_limit=True)


#emojis

Sky = [":sunny:",":partly_sunny:",":sun_behind_cloud:",
        ":sun_behind_large_cloud:",":sun_behind_small_cloud:",
        ":waning_gibbous_moon:",":full_moon:",":new_moon:",
        ":crescent_moon:",":last_quarter_moon:",":sun_behind_rain_cloud:",
        "	:sun_with_face:",":smiling_face_with_sunglasses:",
        "	:waning_crescent_moon:",":waxing_crescent_moon:"
     ]


Fishes = [":dolphin:",":tropical_fish:",
          ":fish:",":blowfish:",":fishing_pole_and_fish:",
          ":shark:",":seal:",":crab:"]


Sea =[":ocean:",":water_wave:"] 

People = ["	:man_swimming_dark_skin_tone:",":man_swimming_light_skin_tone:",
        ":woman_swimming_dark_skin_tone:,:woman_swimming:,:person_swimming:"
	    ":woman_surfing:",":man_surfing:","	:woman_swimming_medium_skin_tone:",
        ":woman_surfing_medium-dark_skin_tone:",":person_surfing_medium_skin_tone:",
        ":man_surfing_dark_skin_tone:"]

Beach_stuff = [":palm_tree:",":beach_with_umbrella:", 
              ":umbrella_on_ground:",]


#randomising elements 

while True:
    sky = random.choice(Sky)
    sea = random.choice(Sea)
    beach_stuff  = random.choice(Beach_stuff)
    fish = random.choice(Fishes)
    people = random.choice(People)

    cloud  = ("☁️") * 5


    tweet0 = (emoji.emojize(sky, use_aliases=True))
    tweet1 = (emoji.emojize(sea, use_aliases=True)) * 4
    tweet2 = (emoji.emojize(sea, use_aliases=True)) * 2
    tweet3 = (emoji.emojize(beach_stuff, use_aliases=True))
    tweet4 = (emoji.emojize(fish, use_aliases=True))
    tweet5 = (emoji.emojize(people, use_aliases=True))



#organising emojis 
    api.update_status(status=(tweet0  +" " +  cloud +"\n"+"\n"+ " " + " " +" " + " " + " " + " " +  " " + " " + tweet4 +"\n"+"\n"+tweet3+tweet1+tweet5+tweet2+tweet3))
   
    time.sleep(1800)


