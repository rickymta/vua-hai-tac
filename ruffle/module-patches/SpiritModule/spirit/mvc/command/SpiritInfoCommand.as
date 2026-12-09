package spirit.mvc.command
{
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.proxy.SpiritNetProxy;
   import util.Globalization;
   
   public class SpiritInfoCommand extends SimpleCommand
   {
      
      public function SpiritInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SPIRIT_EQUIP:
            case NoticeConst.CS_SPIRIT_UNEQUIP:
               break;
            case NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP:
               this.normalTrain(_loc2_.spiritData);
               break;
            case NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP_ONEKEY:
               this.normalTrainOneKey(_loc2_.spiritData);
               break;
            case NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP:
               this.goldTrain(_loc2_.spiritData);
               break;
            case NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP_ONEKEY:
               this.goldTrainOneKey(_loc2_.spiritData);
               break;
            case NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP:
               this.itemTrain(_loc2_.spiritData,_loc2_.itemData);
               break;
            case NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP_ONEKEY:
               this.itemTrainOneKey(_loc2_.spiritData,_loc2_.itemData);
               break;
            case NoticeConst.CS_SPIRIT_SCENE_PUTINTOCAVE:
               this.putIntoCave(_loc2_.spiritData);
         }
      }
      
      private function equip(param1:SpiritData) : void
      {
         var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         _loc2_.equip(param1.uid);
      }
      
      private function unequip(param1:SpiritData) : void
      {
         var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         _loc2_.unequip(param1.uid);
      }
      
      private function levelCheck(param1:int) : Boolean
      {
         if(param1 >= MainData.getInstance().groupData.roleModle.level)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.49"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return false;
         }
         return true;
      }
      
      private function maxExpCheck(param1:SpiritData, param2:int, param3:Function) : void
      {
         var _loc4_:int = int(SpiritManager.instance.getSpiritOverExp(param1,param2));
         if(_loc4_ > 0)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.50"),_loc4_),param3,null,0,true);
         }
         else
         {
            param3 && param3();
         }
      }
      
      private function normalTrain(param1:SpiritData) : void
      {
         var dataProxy:SpiritDataProxy;
         var normal_feed_times:int;
         var xml:XML;
         var userExp:Number;
         var needExp:int = 0;
         var spiritExp:int = 0;
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         okHandler = function():void
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - needExp;
            var _loc1_:String = spiritData.uid;
            var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc2_.normalAddExp(int(_loc1_),1,needExp,spiritExp);
         };
         if(!this.levelCheck(spiritData.level))
         {
            return;
         }
         dataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         normal_feed_times = dataProxy.getSpiritNormalFeedTimes();
         if(normal_feed_times < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.51"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         xml = SpiritManager.instance.getSpiritXml(spiritData.tid);
         needExp = int(xml.@normal_grow);
         userExp = Number(MainData.getInstance().userData.experience_num);
         spiritExp = int(xml.@normal_grow_exp);
         if(userExp < needExp)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.52"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         this.maxExpCheck(spiritData,spiritExp,okHandler);
      }
      
      private function normalTrainOneKey(param1:SpiritData) : void
      {
         var dataProxy:SpiritDataProxy;
         var xml:XML;
         var userExp:Number;
         var normal_feed_times:int = 0;
         var needExp:int = 0;
         var spiritExp:int = 0;
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         okHandler = function():void
         {
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - needExp;
            var _loc1_:String = spiritData.uid;
            var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc2_.normalOneKeyAddExp(int(_loc1_),normal_feed_times,needExp,spiritExp);
         };
         if(!this.levelCheck(spiritData.level))
         {
            return;
         }
         dataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         normal_feed_times = dataProxy.getSpiritNormalFeedTimes();
         if(normal_feed_times < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.51"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         xml = SpiritManager.instance.getSpiritXml(spiritData.tid);
         needExp = int(xml.@normal_grow) * normal_feed_times;
         userExp = Number(MainData.getInstance().userData.experience_num);
         spiritExp = int(xml.@normal_grow_exp) * normal_feed_times;
         if(userExp < needExp)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.52"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.53"),needExp,spiritExp),function():void
         {
            maxExpCheck(spiritData,spiritExp,okHandler);
         },null,0,true);
      }
      
      private function goldTrain(param1:SpiritData) : void
      {
         var dataProxy:SpiritDataProxy;
         var gold_feed_times:int;
         var xml:XML;
         var userGold:Number;
         var text:String;
         var needGold:int = 0;
         var spiritExp:int = 0;
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         okHandler = function():void
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            var _loc1_:String = spiritData.uid;
            var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc2_.goldAddExp(int(spiritData.uid),1,needGold,spiritExp);
         };
         if(!this.levelCheck(spiritData.level))
         {
            return;
         }
         dataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         gold_feed_times = dataProxy.getSpiritGoldFeedTimes();
         if(gold_feed_times < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.54"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         xml = SpiritManager.instance.getSpiritXml(spiritData.tid);
         needGold = int(xml.@gold_grow);
         userGold = Number(MainData.getInstance().userData.gold_num);
         spiritExp = int(xml.@gold_grow_exp);
         if(userGold < needGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.55"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         text = StringUtil.substitute(Globalization.getString("spirit.56"),needGold,spiritExp);
         SpiritManager.instance.showGoldNotice(CloseNoticeFuncNode.NODE_SPIRIT_TRAIN,text,function():void
         {
            maxExpCheck(spiritData,spiritExp,okHandler);
         });
      }
      
      private function goldTrainOneKey(param1:SpiritData) : void
      {
         var dataProxy:SpiritDataProxy;
         var xml:XML;
         var userGold:Number;
         var text:String;
         var gold_feed_times:int = 0;
         var needGold:int = 0;
         var spiritExp:int = 0;
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         okHandler = function():void
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            var _loc1_:String = spiritData.uid;
            var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc2_.goldOneKeyAddExp(int(_loc1_),gold_feed_times,needGold,spiritExp);
         };
         if(!this.levelCheck(spiritData.level))
         {
            return;
         }
         dataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         gold_feed_times = dataProxy.getSpiritGoldFeedTimes();
         if(gold_feed_times < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.54"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         xml = SpiritManager.instance.getSpiritXml(spiritData.tid);
         needGold = int(xml.@gold_grow) * gold_feed_times;
         userGold = Number(MainData.getInstance().userData.gold_num);
         spiritExp = int(xml.@gold_grow_exp) * gold_feed_times;
         if(userGold < needGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.55"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         text = StringUtil.substitute(Globalization.getString("spirit.56"),needGold,spiritExp);
         SpiritManager.instance.showGoldNotice(CloseNoticeFuncNode.NODE_SPIRIT_TRAIN,text,function():void
         {
            maxExpCheck(spiritData,spiritExp,okHandler);
         });
      }
      
      private function itemTrain(param1:SpiritData, param2:String) : void
      {
         var dtArray:Array;
         var itemName:String;
         var itemHasNum:int;
         var itemId:String = null;
         var itemNeedNum:int = 0;
         var perExp:int = 0;
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         var itemData:String = param2;
         okHandler = function():void
         {
            var _loc1_:String = spiritData.uid;
            var _loc2_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc2_.useItemToAddExp(int(_loc1_),int(itemId),itemNeedNum,perExp);
         };
         if(!this.levelCheck(spiritData.level))
         {
            return;
         }
         dtArray = itemData.split("|");
         itemId = dtArray[0];
         itemNeedNum = int(dtArray[1]);
         perExp = int(dtArray[2]);
         itemName = ItemManager.getInstance().getItemTemplate(itemId).name;
         itemHasNum = int(MainData.getInstance().bagData.userBag.numItems(int(itemId)));
         if(itemHasNum < itemNeedNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.57"),itemName),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         this.maxExpCheck(spiritData,perExp,okHandler);
      }
      
      private function itemTrainOneKey(param1:SpiritData, param2:String) : void
      {
         var dtArray:Array;
         var itemNeedNum:int;
         var perExp:int;
         var itemName:String;
         var itemHasNum:int;
         var item:IBasicInterface;
         var name:String;
         var itemId:String = null;
         var multiNum:int = 0;
         var multiExp:int = 0;
         var spiritUid:String = null;
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         var itemData:String = param2;
         okHandler = function():void
         {
            var _loc1_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc1_.useItemToAddExp(int(spiritUid),int(itemId),multiNum,multiExp);
         };
         if(!this.levelCheck(spiritData.level))
         {
            return;
         }
         dtArray = itemData.split("|");
         itemId = dtArray[0];
         itemNeedNum = int(dtArray[1]);
         perExp = int(dtArray[2]);
         itemName = ItemManager.getInstance().getItemTemplate(itemId).name;
         itemHasNum = int(MainData.getInstance().bagData.userBag.numItems(int(itemId)));
         if(itemHasNum < itemNeedNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.58"),itemName),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         item = ItemManager.getInstance().getItemTemplate(itemId);
         name = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(item.quality)) + "\">" + item.name + "</font>";
         multiNum = int(itemHasNum / itemNeedNum) * itemNeedNum;
         multiExp = int(itemHasNum / itemNeedNum) * perExp;
         spiritUid = spiritData.uid;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.59"),name,multiNum,multiExp),function():void
         {
            maxExpCheck(spiritData,multiExp,okHandler);
         },null,0,true);
      }
      
      private function putIntoCave(param1:SpiritData) : void
      {
         var okHandler:Function = null;
         var spiritData:SpiritData = param1;
         okHandler = function():void
         {
            var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
            var _loc2_:Boolean = _loc1_.isSpiritCaveFull();
            if(_loc2_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("spirit.61"),
                  "textFormat":TextFormatLib.format_0xff0000_14px
               });
               return;
            }
            var _loc3_:String = spiritData.uid;
            var _loc4_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc4_.putElvesToCave(int(_loc3_));
         };
         PopUpCenter.confirmWin(Globalization.getString("spirit.60"),okHandler,null,0,true);
      }
   }
}

