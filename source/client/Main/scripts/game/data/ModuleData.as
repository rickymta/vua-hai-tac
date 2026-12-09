package game.data
{
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.openModule;
   
   public class ModuleData
   {
      
      public static var crossServerShipFightReports:Array;
      
      public static var crossServerPetIsFree:Boolean;
      
      public static var unionSkillPoint:int;
      
      public static var crossServerShipFightGold:int;
      
      public static var treeLevel:int;
      
      public static var treeTotalGrow:Number;
      
      public static var allEventMyTotalDonation:int;
      
      public static var nowEventMyTotalDonation:int;
      
      public static var nowEventMyGuildTotalDonation:int;
      
      public static var isInAbysscopy:Boolean;
      
      public static var abyssCopys:Vector.<AbyssCopysData>;
      
      public static var purchasedChallengeTimes:int;
      
      public static var canBuyChallengeTimes:int;
      
      public static var challengeRemainderTimes:int;
      
      public static var exerciseRemainderTimes:int;
      
      public static var backPage:int;
      
      public static var singlePageShowMax:int;
      
      public static var totalPages:int;
      
      public static var notConfirm:Vector.<String> = new Vector.<String>();
      
      public function ModuleData()
      {
         super();
      }
      
      public static function getNotConfirm(param1:String) : Boolean
      {
         var _loc2_:* = int(notConfirm.length - 1);
         while(_loc2_ > -1)
         {
            if(notConfirm[_loc2_] == param1)
            {
               return true;
            }
            _loc2_--;
         }
         return false;
      }
      
      public static function abyssCopysCS(param1:int = -1) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_GET_USER_INFO,_abyssCopysRE);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_GET_USER_INFO,new SocketCallback(NetConst.RE_ABYSSCOPY_GET_USER_INFO,[param1]));
      }
      
      private static function _abyssCopysRE(param1:SocketDataEvent) : void
      {
         var copyList:Object = null;
         var copyVO:AbyssCopysData = null;
         var key:String = null;
         var copysXMLList:XMLList = null;
         var xmlLen:int = 0;
         var copyID:int = 0;
         var notIn:Boolean = false;
         var end:int = 0;
         var i:int = 0;
         var vipAbyssBuy:int = 0;
         var copyIDChat:int = 0;
         var j:int = 0;
         var event:SocketDataEvent = param1;
         singlePageShowMax = 6;
         totalPages = 1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_GET_USER_INFO,_abyssCopysRE);
         copyList = event.data.copyList;
         abyssCopys = new Vector.<AbyssCopysData>();
         for(key in copyList)
         {
            copyVO = new AbyssCopysData();
            copyVO.id = int(key);
            copyVO.state = int(copyList[key]);
            abyssCopys[abyssCopys.length] = copyVO;
         }
         copysXMLList = XmlManager.abyss_copy.abyss_copy;
         xmlLen = copysXMLList.length();
         end = abyssCopys.length - 1;
         i = 0;
         while(i < xmlLen)
         {
            copyID = int(copysXMLList[i].@id);
            notIn = true;
            j = end;
            while(j > -1)
            {
               if(copyID == abyssCopys[j].id)
               {
                  notIn = false;
               }
               j--;
            }
            if(notIn)
            {
               copyVO = new AbyssCopysData();
               copyVO.id = copyID;
               copyVO.state = 2;
               abyssCopys[abyssCopys.length] = copyVO;
               break;
            }
            i++;
         }
         abyssCopys.fixed = true;
         _copyConfig();
         purchasedChallengeTimes = event.data.weekBuyNum;
         vipAbyssBuy = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@vipAbyssBuy);
         canBuyChallengeTimes = vipAbyssBuy - purchasedChallengeTimes;
         if(canBuyChallengeTimes < 0)
         {
            canBuyChallengeTimes = 0;
         }
         challengeRemainderTimes = event.data.weekClgNum;
         exerciseRemainderTimes = 0;
         copyIDChat = int(event.callbackParames[0]);
         if(copyIDChat == -1)
         {
            AppFacade.instance.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
         }
         else
         {
            i = abyssCopys.length - 1;
            while(i > -1)
            {
               copyVO = abyssCopys[i];
               if(copyIDChat == copyVO.id && copyVO.state == 3)
               {
                  ModuleData.backPage = Math.ceil((i + 1) / singlePageShowMax);
                  openModule(ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE,true,[copyVO,ModuleData.purchasedChallengeTimes,ModuleData.canBuyChallengeTimes,ModuleData.challengeRemainderTimes,ModuleData.exerciseRemainderTimes]);
                  return;
               }
               i--;
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("abysscopy.35"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private static function _copyConfig() : void
      {
         var copyVO:AbyssCopysData = null;
         var node:XML = null;
         var sortAscending:Function = null;
         sortAscending = function(param1:AbyssCopysData, param2:AbyssCopysData):Number
         {
            if(param1.level < param2.level)
            {
               return -1;
            }
            if(param1.level > param2.level)
            {
               return 1;
            }
            return 0;
         };
         var i:int = abyssCopys.length - 1;
         while(i > -1)
         {
            copyVO = abyssCopys[i];
            node = XmlManager.abyss_copy.abyss_copy.(@id == copyVO.id)[0];
            copyVO.name = String(node.@name);
            copyVO.level = int(node.@level);
            copyVO.iconURL = "copy/copyThum/" + String(node.@img) + ".png";
            copyVO.bossName = String(node.@bossName);
            copyVO.bossIconURL = "bitmaps/heroHeads/headsmall/" + String(node.@bossImg) + ".png";
            copyVO.bossLevel = String(node.@bossLevel);
            copyVO.bossInfo = String(node.@bossInfo);
            copyVO.rewardGoods = _rewardGoods(String(node.@rewardGoods));
            copyVO.rewardExperience = int(node.@rewardExperience);
            copyVO.rewardBelly = int(node.@rewardBelly);
            copyVO.dropGoods = String(node.@dropGoods).split(",");
            if(int(node.@preCopyId))
            {
               copyVO.tip = _copyTip(int(node.@preCopyId));
            }
            copyVO.townID = int(XmlManager.abyss_room.abyss_room.(@id == String(node.@roomIds).split(",")[0])[0].@townId);
            node = XmlManager.copyTeamConf.copy_team.(@id == copyVO.id)[0];
            copyVO.teamLimit = String(node.@teamLimit).split(",");
            copyVO.maxPlayerNum = int(node.@maxPlayerNum);
            i--;
         }
         abyssCopys = abyssCopys.sort(sortAscending);
         totalPages = Math.ceil(abyssCopys.length / singlePageShowMax);
      }
      
      private static function _copyTip(param1:int) : String
      {
         var armyXML:XML = null;
         var xmlList:XMLList = null;
         var needPassCopyName:String = null;
         var needPassArmyName:String = null;
         var armyID:int = param1;
         armyXML = XmlManager.armyConf.army.(@id == armyID)[0];
         xmlList = XmlManager.abyss_copy.abyss_copy.(@id == armyXML.@copyID);
         if(xmlList.length())
         {
            needPassCopyName = String(xmlList[0].@name);
         }
         else
         {
            needPassCopyName = String(XmlManager.copyConf.copy.(@id == armyXML.@copyID)[0].@name);
         }
         needPassArmyName = String(armyXML.@name);
         return StringUtil.substitute(Globalization.getString("abysscopy.11"),needPassCopyName,needPassArmyName);
      }
      
      private static function _rewardGoods(param1:String) : Vector.<Vector.<int>>
      {
         var _loc2_:Vector.<Vector.<int>> = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         if(param1 == "")
         {
            _loc2_ = new Vector.<Vector.<int>>();
         }
         else
         {
            _loc3_ = param1.split(",");
            _loc4_ = int(_loc3_.length);
            _loc2_ = new Vector.<Vector.<int>>(_loc4_,true);
            _loc5_ = int(_loc4_ - 1);
            while(_loc5_ > -1)
            {
               _loc2_[_loc5_] = Vector.<int>(String(_loc3_[_loc5_]).split("|"));
               _loc2_[_loc5_].fixed = true;
               _loc5_--;
            }
         }
         return _loc2_;
      }
      
      public static function currentPage() : int
      {
         var _loc5_:int = 0;
         var _loc1_:int = 1;
         var _loc2_:int = int(abyssCopys.length);
         var _loc3_:int = _loc2_ - 1;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = abyssCopys[_loc4_].state;
            if(_loc5_ == 2)
            {
               _loc1_ = _loc4_ + 1;
               break;
            }
            if(_loc4_ == _loc3_ && _loc5_ == 3)
            {
               _loc1_ = _loc2_;
            }
            _loc4_++;
         }
         return Math.ceil(_loc1_ / singlePageShowMax);
      }
   }
}

