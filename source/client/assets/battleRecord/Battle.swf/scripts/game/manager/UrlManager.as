package game.manager
{
   import flash.utils.Dictionary;
   import mx.resources.ResourceManager;
   import util.Globalization;
   
   public class UrlManager
   {
      
      public function UrlManager()
      {
         super();
      }
      
      public static function getNpcUrl(param1:int) : String
      {
         return "tz/npc/npc" + convert(param1) + ".tz.txt";
      }
      
      public static function getEffectUrl(param1:int) : String
      {
         return "tz/effect/effect" + convert(param1) + ".tz.txt";
      }
      
      public static function getXmlUrl(param1:String) : String
      {
         return "xmls/" + param1 + ".xml";
      }
      
      public static function getUnionSkillIconUrl(param1:int) : String
      {
         return "bitmaps/unionSkill/" + param1 + ".png";
      }
      
      public static function getTechIconUrl(param1:int) : String
      {
         return "bitmaps/tech/" + param1 + ".png";
      }
      
      public static function getVIPLevelIconUrl(param1:int) : String
      {
         return "ui/more/userBox/VIP" + param1 + ".png";
      }
      
      public static function getChapterEffectUrl(param1:int) : String
      {
         return "swfs/chapter/" + param1 + ".swf";
      }
      
      public static function getBodyUrl(param1:int, param2:int) : String
      {
         var _loc3_:String = convert(param1);
         return "tz/body/body" + _loc3_ + "_" + param2 + ".tz.txt";
      }
      
      public static function getHitBodyFightUrl(param1:int) : String
      {
         return "swfs/fightCamp/hero/" + param1 + ".swf";
      }
      
      public static function getMapSwf(param1:int) : String
      {
         return "map/swf/" + param1 + ".swf";
      }
      
      public static function getHarBourTile(param1:int) : String
      {
         return "bitmaps/harbour/" + param1 + ".png";
      }
      
      public static function getMcUrl(param1:String) : String
      {
         return "swfs/mc/" + param1 + ".swf";
      }
      
      public static function getMiniMapFile(param1:int) : String
      {
         return "map/small/" + param1 + ".jpg";
      }
      
      public static function getMapData(param1:int) : String
      {
         return "map/" + param1 + ".m";
      }
      
      public static function getNPCAbilityBmp(param1:int) : String
      {
         return "bitmaps/npcAbility/" + param1 + ".png";
      }
      
      private static function convert(param1:int) : String
      {
         var _loc2_:String = param1.toString();
         return "0000".substr(0,4 - _loc2_.length) + _loc2_;
      }
      
      public static function getNPCHeaderState_accept() : String
      {
         return "tz/effect/effect0002.tz.txt";
      }
      
      public static function getNPCHeaderState_excute() : String
      {
         return "tz/effect/effect0003.tz.txt";
      }
      
      public static function getNPCHeaderState_noAccept() : String
      {
         return "tz/effect/effect0003.tz.txt";
      }
      
      public static function getNPCHeaderState_finish() : String
      {
         return "tz/effect/effect0004.tz.txt";
      }
      
      public static function getBoatSwf(param1:int) : String
      {
         return "sailBoat/boat_" + param1 + ".swf";
      }
      
      public static function getBoatRoomIcon(param1:String) : String
      {
         return "bitmaps/" + param1;
      }
      
      public static function getGuildScienceIcon(param1:String) : String
      {
         return "bitmaps/guildScience/" + param1;
      }
      
      public static function getNPCHeaderUrl(param1:int) : String
      {
         return "swfs/npcHeads/" + param1 + ".swf";
      }
      
      public static function getUserHeadUrl(param1:String) : String
      {
         return "bitmaps/userHeads/" + param1;
      }
      
      public static function getUserSmallHeadUrl(param1:String) : String
      {
         return "bitmaps/userSmallHeads/" + param1;
      }
      
      public static function getHeroUrl(param1:String) : String
      {
         return "bitmaps/heroHeads/" + param1;
      }
      
      public static function getUnknowHero() : String
      {
         return "bitmaps/heroHeads/unknowHero.png";
      }
      
      public static function getNpcHeroUrl(param1:String) : String
      {
         return "bitmaps/heroHeads/headsmall/" + param1 + ".png";
      }
      
      public static function getPetIconUrl(param1:String) : String
      {
         return "bitmaps/petIcon/" + param1;
      }
      
      public static function getArmyGroupUrl(param1:String) : String
      {
         return "bitmaps/armyGroupHead/" + param1 + ".png";
      }
      
      public static function getItemImgUrl(param1:String) : String
      {
         return "bitmaps/" + param1;
      }
      
      public static function getFormationIconUrl(param1:String) : String
      {
         return "bitmaps/formation/" + param1;
      }
      
      public static function getSkillRangeImg(param1:String) : String
      {
         return "bitmaps/skillRangeImg/" + param1;
      }
      
      public static function getBoatIcon(param1:String) : String
      {
         return "bitmaps/sailBoat/" + param1;
      }
      
      public static function getRoleImgUrl(param1:String) : String
      {
         return "bitmaps/role/" + param1;
      }
      
      public static function getRoleSwfUrl(param1:String) : String
      {
         return "swfs/createRole/" + param1;
      }
      
      public static function getEnchanceGemMiniIcon(param1:String) : String
      {
         return "bitmaps/enchanceGem/" + param1;
      }
      
      public static function getRwardImgUrl(param1:String) : String
      {
         return "bitmaps/reward/" + param1;
      }
      
      public static function getPetSkillImgUrl(param1:String) : String
      {
         return "bitmaps/petSkill/" + param1;
      }
      
      public static function getheroNatureSkillImgUrl(param1:String) : String
      {
         return "bitmaps/heroNatureSkill/" + param1;
      }
      
      public static function getCopyMapData(param1:int) : String
      {
         return "copy/copyMap/copy_" + param1 + ".cxml";
      }
      
      public static function getCopyMapAssets(param1:String, param2:String) : String
      {
         switch(param1)
         {
            case "foregrounds":
            case "backgrounds":
            case "models":
               return "copy/copyAssets/" + param1 + "/" + param2;
            default:
               throw new Error("错误的副本资源类型");
         }
      }
      
      public static function getCopyChooser(param1:int) : String
      {
         return "copy/copy_choosers/copy_chooser_" + param1 + "/copy_chooser_" + param1 + ".swf";
      }
      
      public static function getTrainVassalUrl(param1:String) : String
      {
         return "bitmaps/trainVassal/" + param1;
      }
      
      public static function getCopyTeamImgUrl(param1:String) : String
      {
         return "bitmaps/copyTeam/" + param1;
      }
      
      public static function getTalkEventUrl(param1:String) : String
      {
         return "bitmaps/heroHeads/headbig/" + param1 + ".png";
      }
      
      public static function getTalkUIGirlUrl() : String
      {
         return "bitmaps/talks/talkUIGirl.png";
      }
      
      public static function getWorldResBattleUrl(param1:String) : String
      {
         return "bitmaps/worldResBattle/" + param1;
      }
      
      public static function getTreasureUrl(param1:String) : String
      {
         return "bitmaps/treasure/" + param1 + ".jpg";
      }
      
      public static function getTreasureHuntCartoon() : String
      {
         return "swfs/treasure/treasureHuntCartoon.swf";
      }
      
      public static function getTreasureCartoon() : String
      {
         return "swfs/treasure/treasureNpc.swf";
      }
      
      public static function getTreasureShipUrl(param1:String) : String
      {
         return "bitmaps/treasure/" + param1 + ".png";
      }
      
      public static function getTreasureMapUrl(param1:String) : String
      {
         return "bitmaps/treasure/treasureMap/" + param1 + ".png";
      }
      
      public static function getNpcTreasureShipUrl(param1:String) : String
      {
         return "bitmaps/npcTreasure/" + param1 + ".png";
      }
      
      public static function getGroupByID(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.xihai;
               break;
            case 2:
               _loc2_ = Globalization.nanhai;
               break;
            case 3:
               _loc2_ = Globalization.beihai;
               break;
            default:
               _loc2_ = ResourceManager.getInstance().getString("Globalization","RankWindow.48");
         }
         return _loc2_;
      }
      
      public static function getEmblemUrl(param1:int) : String
      {
         var xml:XML = null;
         var emblemID:int = param1;
         xml = XmlManager.unionEmblem.emblem.(@id == emblemID)[0];
         return "bitmaps/unionLogo/" + xml.@res;
      }
      
      public static function getEmblemSmallUrl(param1:int) : String
      {
         return "bitmaps/unionSmallLogo/" + XmlManager.unionEmblemHash[param1].@smallRes;
      }
      
      public static function getArenaUrl(param1:String) : String
      {
         return "bitmaps/arena/" + param1;
      }
      
      public static function getHeroCopyFace(param1:String) : String
      {
         return "bitmaps/heroHeads/" + param1;
      }
      
      public static function getHeroFriendsUrl(param1:String) : String
      {
         return "bitmaps/HeroFriend/" + param1;
      }
      
      public static function getDayTaskIcon(param1:String) : String
      {
         return "bitmaps/daytask/" + param1 + ".png";
      }
      
      public static function getHeroModelSWF(param1:String) : String
      {
         return "battle/" + param1;
      }
      
      public static function getTeamWarSourcePath(param1:String) : String
      {
         return "teamWar/" + param1;
      }
      
      public static function getBattleSoundPath(param1:String) : String
      {
         return "sounds/" + param1;
      }
      
      public static function getEquipmentUrl(param1:String) : String
      {
         return "bitmaps/equipment/" + param1;
      }
      
      public static function getEquipmentSwf(param1:String) : String
      {
         return "swfs/equipment/" + param1 + ".swf";
      }
      
      public static function getUserOnHookSwf(param1:String) : String
      {
         return "swfs/userOnHook/" + param1 + ".swf";
      }
      
      public static function getOnHookUrl(param1:String) : String
      {
         return "bitmaps/onHook/" + param1 + ".png";
      }
      
      public static function getCopyPrizeUrl(param1:String) : String
      {
         return "bitmaps/copyPrize/" + param1;
      }
      
      public static function getCopyPrizeSwf(param1:String) : String
      {
         return "swfs/copyPrize/" + param1;
      }
      
      public static function getGemExploreUrl(param1:String) : String
      {
         return "bitmaps/gemExplore/" + param1;
      }
      
      public static function getGemExploreSwf(param1:String) : String
      {
         return "swfs/gemExplore/" + param1 + ".swf";
      }
      
      public static function getKitchenDishUrl(param1:String) : String
      {
         return "bitmaps/kitchen/" + param1;
      }
      
      public static function getMakeDishUrl(param1:String) : String
      {
         return "swfs/kitchen/" + param1 + ".swf";
      }
      
      public static function getSWFModel(param1:String) : String
      {
         return "modules/" + param1;
      }
      
      public static function getSmallMapBg(param1:int) : String
      {
         return "map/smallbg/" + param1 + ".jpg";
      }
      
      public static function getSkillUrl(param1:String) : String
      {
         return "bitmaps/skills/" + param1;
      }
      
      public static function getCopyThum(param1:String) : String
      {
         return "copy/copyThum/" + param1;
      }
      
      public static function getEliteCopyFlag(param1:String) : String
      {
         return "copy/eliteCopyFlag/" + param1;
      }
      
      public static function getEliteCopyThum(param1:String) : String
      {
         return "copy/eliteCopyThum/" + param1;
      }
      
      public static function getArmyImgUrl(param1:String) : String
      {
         return "copy/ArmyImgs/" + param1 + ".png";
      }
      
      public static function getAchievementUrl(param1:String) : String
      {
         return "swfs/achievement/" + param1 + ".swf";
      }
      
      public static function getAchievementImgUrl(param1:String) : String
      {
         return "bitmaps/achievement/" + param1 + ".png";
      }
      
      public static function getBGMUrl(param1:String) : String
      {
         return "music/bgm/" + param1 + ".mp3";
      }
      
      public static function getBattleBackGroundImgUrl(param1:String) : String
      {
         return "bitmaps/battleBackground/" + param1;
      }
      
      public static function getActivityIconUrl(param1:String) : String
      {
         return "bitmaps/activity/icon/" + param1 + ".png";
      }
      
      public static function getActivityBGUrl(param1:String) : String
      {
         return "bitmaps/activity/background/" + param1 + ".jpg";
      }
      
      public static function getSexUrl(param1:Boolean) : String
      {
         if(param1)
         {
            return "bitmaps/sexIcon/boy.png";
         }
         return "bitmaps/sexIcon/girl.png";
      }
      
      public static function getBattlefieldLeftBoatUrl(param1:int) : String
      {
         return "swfs/worldResBattle/boatLeft" + param1 + ".swf";
      }
      
      public static function getBattlefieldRightBoatUrl(param1:int) : String
      {
         return "swfs/worldResBattle/boatRight" + param1 + ".swf";
      }
      
      public static function getTalkRefreshMC() : String
      {
         return "swfs/talks/talksRefresh.swf";
      }
      
      public static function getTalkRefreshOverMC() : String
      {
         return "swfs/talks/refreshOver.swf";
      }
      
      public static function getTalksEventHeadIco(param1:String) : String
      {
         return "bitmaps/talkEvents/" + param1 + ".png";
      }
      
      public static function getTreasureBg() : String
      {
         return "bitmaps/treasure/treasureBg.jpg";
      }
      
      public static function getActivityArmyImg() : String
      {
         return "bitmaps/treasure/treasureBg.jpg";
      }
      
      public static function getGuideImg(param1:int) : String
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.guideXMl.guide.(@id == id)[0];
         return "bitmaps/guide/" + xml.@url;
      }
      
      public static function getPetHeadBig(param1:int) : String
      {
         return "bitmaps/petheadbig/" + param1 + ".png";
      }
      
      public static function getFaceUrl(param1:String) : String
      {
         return "bitmaps/face/" + param1;
      }
      
      public static function getValuabelBookImg(param1:String) : String
      {
         return "bitmaps/book/" + param1 + ".jpg";
      }
      
      public static function getOpenPrizeImg(param1:String) : String
      {
         return "bitmaps/openprize/" + param1;
      }
      
      public static function getGoodWillClassItemImg(param1:String) : String
      {
         if(param1 == null || param1 == "")
         {
            throw new Error("getGoodWillClassItemImg 输入参数为空::bug id : 2012-7-6 14:53:07");
         }
         return "bitmaps/" + param1;
      }
      
      public static function getConsumptionTotalIMG(param1:String) : String
      {
         return "bitmaps/consumptionTotal/" + param1;
      }
      
      public static function getHolidayActivityIMG(param1:String) : String
      {
         return "bitmaps/holidayActivity/" + param1;
      }
      
      public static function getAllBlueIMG(param1:String) : String
      {
         return "bitmaps/allBlue/" + param1 + ".png";
      }
      
      public static function getActivitySignIMG(param1:String) : String
      {
         return "bitmaps/activitySign/" + param1;
      }
      
      public static function getTreasureSmithIMG(param1:String) : String
      {
         return "bitmaps/treasureSmith/" + param1 + ".jpg";
      }
      
      public static function getCardHeroImg(param1:String) : String
      {
         return "bitmaps/" + param1;
      }
      
      public static function getMonsterXmls(param1:Array = null, param2:int = 0) : Array
      {
         var _loc4_:Dictionary = null;
         var _loc5_:Array = null;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         if(param1 == null && param2 == 0)
         {
            return [];
         }
         var _loc3_:Array = [];
         if(param1)
         {
            _loc4_ = new Dictionary();
            _loc5_ = [];
            for each(_loc6_ in param1)
            {
               _loc7_ = XmlManager.copyNeedMonsterConf.ids[_loc6_];
               if(_loc7_)
               {
                  if(!_loc4_[_loc7_])
                  {
                     _loc4_[_loc7_] = true;
                     _loc5_.push("copy/monsters/copyNeedConf_" + _loc7_ + ".k.xml");
                  }
               }
            }
            _loc3_ = _loc3_.concat(_loc5_);
         }
         if(param2)
         {
            _loc3_.push("copy/monsters/copyNeedConf_" + param2 + ".k.xml");
         }
         return _loc3_;
      }
      
      public static function getCardheroUrl(param1:String) : String
      {
         return "swfs/card/hero/" + param1 + ".swf";
      }
      
      public static function getIntegralGemUrl(param1:String) : String
      {
         return "bitmaps/gemExplore/" + param1 + ".png";
      }
      
      public static function getCruiseUrl(param1:String) : String
      {
         return "bitmaps/cruise/" + param1 + ".png";
      }
      
      public static function getRideDecorationUrl(param1:String) : String
      {
         return "bitmaps/rideDecoration/" + param1;
      }
      
      public static function getSeasoulPalaceUrl(param1:String) : String
      {
         return "bitmaps/seaSoul/" + param1 + ".png";
      }
   }
}

