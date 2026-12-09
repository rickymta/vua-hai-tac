package astrolabe.utill
{
   import astrolabe.view.AstrolabePlateContent;
   import astrolabe.view.utils.GL;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class AstrolabeUtill
   {
      
      private static const fightValue2Word:Object = {
         "E":"E    ",
         "D":"D    ",
         "C":"C    ",
         "BMinus":"B-   ",
         "B":"B    ",
         "BPlus":"B+  ",
         "AMinus":"A-   ",
         "A":"A    ",
         "APlus":"A+  ",
         "SMinus":"S-   ",
         "S":"S    ",
         "SPlus":"S+  ",
         "SSMinus":"SS-  ",
         "SS":"SS   ",
         "SSPlus":"SS+ ",
         "SSSMinus":"SSS- ",
         "SSS":"SSS  ",
         "SSSPlus":"SSS+"
      };
      
      public function AstrolabeUtill()
      {
         super();
      }
      
      public static function activateStar(param1:int) : Boolean
      {
         var _loc2_:AstrolabeNode = MainData.getInstance().astrolabeData.starts[param1];
         return _loc2_.state != AstrolabeConst.COULD_ACTIVE;
      }
      
      public static function activateTray(param1:int) : Boolean
      {
         var _loc2_:AstrolabeNode = MainData.getInstance().astrolabeData.trays[param1][0] as AstrolabeNode;
         return _loc2_.state != AstrolabeConst.NOT_ACTIVE;
      }
      
      public static function stoneNeed(param1:int) : int
      {
         var starXMl:XML = null;
         var node:AstrolabeNode = null;
         var lv:int = 0;
         var expXML:XML = null;
         var limit:String = null;
         var starId:int = param1;
         starXMl = XmlManager.starts.elements().(@astId == starId)[0];
         node = MainData.getInstance().astrolabeData.starts[starId] as AstrolabeNode;
         lv = node ? int(node.level + 1) : 1;
         expXML = XmlManager.starexp.elements().(@id == starXMl.@astExpId)[0];
         if(expXML.attribute("lv_" + lv) == null)
         {
            expXML["@lv_" + lv] = "";
         }
         limit = String(expXML.attribute("lv_" + lv));
         return limit.split("|")[0];
      }
      
      public static function stoneIsEnough(param1:int) : int
      {
         var starXMl:XML = null;
         var node:AstrolabeNode = null;
         var lv:int = 0;
         var expXML:XML = null;
         var limit:String = null;
         var mm:int = 0;
         var starId:int = param1;
         starXMl = XmlManager.starts.elements().(@astId == starId)[0];
         node = MainData.getInstance().astrolabeData.starts[starId] as AstrolabeNode;
         lv = node ? int(node.level + 1) : 1;
         if(node)
         {
            if(lv > int(starXMl.@astLevelLimit))
            {
               return AstrolabeConst.LEVELUP_FULL;
            }
         }
         else if(MainData.getInstance().astrolabeData.isMaxLevel)
         {
            return AstrolabeConst.LEVELUP_FULL;
         }
         expXML = XmlManager.starexp.elements().(@id == starXMl.@astExpId)[0];
         if(expXML.attribute("lv_" + lv) == null)
         {
            expXML["@lv_" + lv] = "";
         }
         limit = String(expXML.attribute("lv_" + lv));
         if(int(limit.split("|")[1]) > MainData.getInstance().groupData.roleModle.level)
         {
            return AstrolabeConst.LEVELUP_USERLEVEL_ERROR;
         }
         mm = int(MainData.getInstance().astrolabeData.stone);
         if(int(limit.split("|")[0]) > MainData.getInstance().astrolabeData.stone)
         {
            return AstrolabeConst.LEVELUP_STONE_ERROR;
         }
         return AstrolabeConst.LEVELUP_OK;
      }
      
      public static function getStepBuyLV(param1:int) : Object
      {
         return {
            "step":(param1 / AstrolabePlateContent.STEPSIZE >> 0) + 1,
            "lv":param1 % AstrolabePlateContent.STEPSIZE >> 0
         };
      }
      
      public static function getMainStarXmlByMainLv(param1:int) : XML
      {
         var stepAndLv:Object;
         var mainTrayXML:XML = null;
         var starsIDArray:Array = null;
         var mainLv:int = param1;
         if(mainLv == 0)
         {
            return null;
         }
         if(mainLv > MainData.getInstance().astrolabeData.mainMaxLevel)
         {
            return null;
         }
         stepAndLv = getStepBuyLV(mainLv);
         if(stepAndLv.lv == 0)
         {
            --stepAndLv.step;
            stepAndLv.lv = 10;
         }
         mainTrayXML = XmlManager.trayMain.elements().(@mainStage == stepAndLv.step)[0];
         starsIDArray = String(mainTrayXML.@mainIDGroup).split(",");
         return XmlManager.starts.elements().(@astId == starsIDArray[stepAndLv.lv - 1])[0];
      }
      
      public static function getTipContent(param1:int) : String
      {
         var node:AstrolabeNode;
         var starXMl:XML = null;
         var trayXMl:XML = null;
         var limits:Array = null;
         var lv:int = 0;
         var startId:int = 0;
         var i:int = 0;
         var lvLimit:Array = null;
         var content:String = null;
         var moreInfo:String = null;
         var name:String = null;
         var fac:Array = null;
         var len:int = 0;
         var yMove:int = 0;
         var gradeValue:String = null;
         var astName:String = null;
         var starXMlb:XML = null;
         var trayXMlb:XML = null;
         var trayNeedGoodsStr:String = null;
         var arr:Array = null;
         var it:IBasicInterface = null;
         var lvNode:* = undefined;
         var tray:int = param1;
         if(!MainData.getInstance().astrolabeData.trays[tray])
         {
            return "";
         }
         node = MainData.getInstance().astrolabeData.trays[tray][0];
         starXMl = XmlManager.starts.elements().(@astId == node.id)[0];
         trayXMl = XmlManager.trayDower.elements().(@giftastID == node.trayID)[0];
         limits = String(starXMl.@astOpenPremiss).split(",");
         lv = 0;
         startId = 0;
         i = 0;
         lvLimit = [];
         i = 0;
         while(i < limits.length)
         {
            if(String(limits[i]).split("|")[0] == "-1")
            {
               lv = int(String(limits[i]).split("|")[1]);
               lvLimit.push({
                  "star":-1,
                  "lv":lv
               });
            }
            else
            {
               startId = int(String(limits[i]).split("|")[0]);
               lv = int(String(limits[i]).split("|")[1]);
               lvLimit.push({
                  "star":startId,
                  "lv":lv
               });
            }
            i++;
         }
         content = "";
         moreInfo = "";
         moreInfo += "\n";
         name = XmlManager.trayDower.elements().(@giftastID == tray)[0].@name;
         moreInfo += StringUtil.substitute(Globalization.getString("Astrolabe.button.mountTooptip"),name) + "\n";
         fac = MainData.getInstance().astrolabeData.giftFac[tray];
         len = int(fac.length);
         i = 0;
         while(i < len)
         {
            yMove = i % 2;
            if(yMove)
            {
               gradeValue = HeroDataUtil.getHeroDefGiftLevelString(fac[i] / 10000);
            }
            else
            {
               gradeValue = HeroDataUtil.getHeroAttGiftLevelString(fac[i] / 10000);
            }
            moreInfo += Globalization.getString(GL.SKILL_PREFIX + (9 + i)) + fightValue2Word[gradeValue];
            moreInfo += yMove ? "\n" : " ";
            i++;
         }
         switch(node.state)
         {
            case AstrolabeConst.NOT_ACTIVE:
               content = StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.1"),trayXMl.@name) + "\n";
               break;
            case AstrolabeConst.COULD_ACTIVE:
               content = StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.1b"),trayXMl.@name) + "\n";
               break;
            case AstrolabeConst.HAD_ACTIVE:
               content = StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.1c"),trayXMl.@name) + "\n";
         }
         switch(node.state)
         {
            case AstrolabeConst.NOT_ACTIVE:
            case AstrolabeConst.COULD_ACTIVE:
               if(starXMl.@astOpenUserLevel != "")
               {
                  content += StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.2"),starXMl.@astOpenUserLevel);
               }
               if(starXMl.@astOpenUserOcc != "")
               {
                  content += StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.3"),starXMl.@astOpenUserOcc);
               }
               for each(lvNode in lvLimit)
               {
                  if(lvNode.star == -1)
                  {
                     content += StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.4"),AstrolabeUtill.getStepBuyLV(lv).step,AstrolabeUtill.getStepBuyLV(lv).lv);
                  }
                  else
                  {
                     starXMlb = XmlManager.starts.elements().(@astId == lvNode.star)[0];
                     if(String(starXMlb.@astOpenTrayId) != "")
                     {
                        trayXMlb = XmlManager.trayDower.elements().(@giftastID == String(starXMlb.@astOpenTrayId))[0];
                        astName = trayXMlb.@name.toString();
                        content += StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.9"),astName);
                     }
                  }
               }
         }
         trayNeedGoodsStr = trayNeedGoods(tray);
         if(trayNeedGoodsStr != null)
         {
            content += trayNeedGoodsStr;
         }
         arr = starXMl.@openNeedCostItem.toString().split("|");
         it = arr.length == 2 ? ItemManager.getInstance().getItemTemplate(arr[0]) : null;
         if(it != null)
         {
            content += StringUtil.substitute(Globalization.getString("Globalization.properties"),it.name,arr[1]) + "\n";
         }
         content += moreInfo;
         return content;
      }
      
      public static function trayNeedGoods(param1:int) : String
      {
         var dowerXml:XML = null;
         var node:AstrolabeNode = null;
         var starXml:XML = null;
         var name:String = null;
         var arr:Array = null;
         var it:IBasicInterface = null;
         var trayId:int = param1;
         dowerXml = XmlManager.trayDower.elements().(@giftastID == trayId)[0];
         node = MainData.getInstance().astrolabeData.trays[trayId][0];
         starXml = XmlManager.starts.elements().(@astId == node.id)[0];
         name = dowerXml.@name;
         arr = starXml.@openNeedCostItem.toString().split("|");
         it = arr.length == 2 ? ItemManager.getInstance().getItemTemplate(arr[0]) : null;
         if(arr.length == 2 && ItemManager.getInstance().numItems(int(arr[0])) < int(arr[1]))
         {
            return StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.10"),it.name,arr[1]);
         }
         return null;
      }
      
      public static function takeValue(param1:int) : int
      {
         if(param1 >= 200)
         {
            return 253200 + (param1 - 200) * 80;
         }
         return int((1228000 * Math.log(200 + param1) - 2990 * (200 + param1) + 604140 - 1228000 * Math.log(201)) / 10) * 10;
      }
      
      public static function noOpenAlert() : String
      {
         var tray:int = 0;
         var node:AstrolabeNode = null;
         var starXMl:XML = null;
         var trayXMl:XML = null;
         var limits:Array = null;
         var lv:int = 0;
         var i:int = 0;
         var s:String = null;
         var step:Object = null;
         var name:String = null;
         var splitArr:Array = null;
         tray = int(AstrolabeConst.FIRST_OPEN_DOWER);
         node = MainData.getInstance().astrolabeData.trays[tray][0];
         starXMl = XmlManager.starts.elements().(@astId == node.id)[0];
         trayXMl = XmlManager.trayDower.elements().(@giftastID == node.trayID)[0];
         limits = String(starXMl.@astOpenPremiss).split(",");
         lv = 0;
         i = 0;
         for each(s in limits)
         {
            splitArr = s.split("|");
            if(splitArr[0] == "-1")
            {
               lv = int(splitArr[1]);
               break;
            }
         }
         step = AstrolabeUtill.getStepBuyLV(lv);
         name = XmlManager.trayDower.elements().(@giftastID == tray)[0].@name;
         return StringUtil.substitute(Globalization.getString("AstrolabeTrayTip.8"),step.step,step.lv,starXMl.@astOpenUserOcc,name);
      }
   }
}

