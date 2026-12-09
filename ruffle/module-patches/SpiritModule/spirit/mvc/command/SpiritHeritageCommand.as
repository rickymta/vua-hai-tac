package spirit.mvc.command
{
   import game.data.MainData;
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
   import spirit.mvc.SpiritUtil;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.proxy.SpiritNetProxy;
   import util.Globalization;
   
   public class SpiritHeritageCommand extends SimpleCommand
   {
      
      public function SpiritHeritageCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SPIRIT_HERITAGE_EXP:
               this.heritageExp(_loc2_.src,_loc2_.des,_loc2_.cost);
         }
      }
      
      private function heritageExp(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc5_:SpiritData = _loc4_.getSpiritDataByUid(param1);
         var _loc6_:SpiritData = _loc4_.getSpiritDataByUid(param2);
         var _loc7_:Array = param3.split("|");
         if(_loc7_.length < 2)
         {
            return;
         }
         var _loc8_:int = int(_loc7_[0]);
         if(!this.isValid(_loc5_,_loc6_,_loc7_))
         {
            return;
         }
         switch(_loc8_)
         {
            case SpiritUtil.HRITAGE_COST_ITEM:
               this.itemHeritageExp(_loc5_,_loc6_,_loc7_);
               break;
            case SpiritUtil.HRITAGE_COST_GOLD:
               this.goldHeritageExp(_loc5_,_loc6_,_loc7_);
         }
      }
      
      private function itemHeritageExp(param1:SpiritData, param2:SpiritData, param3:Array) : void
      {
         var heritageExp:int = 0;
         var okHandler:Function = null;
         var src:SpiritData = param1;
         var des:SpiritData = param2;
         var arr:Array = param3;
         okHandler = function():void
         {
            var _loc1_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc1_.heritageExp(int(src.uid),int(des.uid),SpiritUtil.HRITAGE_COST_ITEM);
         };
         var itemTid:int = int(arr[1]);
         var needNum:int = int(arr[2]);
         var hasNum:int = int(MainData.getInstance().bagData.userBag.numItems(itemTid));
         var item:IBasicInterface = ItemManager.getInstance().getItemTemplate(itemTid.toString());
         var name:String = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(item.quality)) + "\">" + item.name + "</font>";
         heritageExp = SpiritManager.instance.getTotalExpBylevel(src.tid,src.level) + src.exp;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.74"),name,needNum,heritageExp),function():void
         {
            maxExpCheck(des,heritageExp,okHandler);
         },null,0,true);
      }
      
      private function goldHeritageExp(param1:SpiritData, param2:SpiritData, param3:Array) : void
      {
         var needGold:int = 0;
         var heritageExp:int = 0;
         var okHandler:Function = null;
         var src:SpiritData = param1;
         var des:SpiritData = param2;
         var arr:Array = param3;
         okHandler = function():void
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            var _loc1_:SpiritNetProxy = facade.retrieveProxy(SpiritNetProxy.NAME) as SpiritNetProxy;
            _loc1_.heritageExp(int(src.uid),int(des.uid),SpiritUtil.HRITAGE_COST_GOLD);
         };
         needGold = int(arr[1]);
         heritageExp = SpiritManager.instance.getTotalExpBylevel(src.tid,src.level) + src.exp;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.75"),needGold,heritageExp),function():void
         {
            maxExpCheck(des,heritageExp,okHandler);
         },null,0,true);
      }
      
      private function maxExpCheck(param1:SpiritData, param2:int, param3:Function) : void
      {
         var _loc4_:int = int(SpiritManager.instance.getSpiritOverExp(param1,param2));
         if(_loc4_ > 0)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("spirit.76"),_loc4_),param3,null,0,true);
         }
         else
         {
            param3 && param3();
         }
      }
      
      private function isValid(param1:SpiritData, param2:SpiritData, param3:Array) : Boolean
      {
         var _loc4_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         if(!_loc4_.isHeritageSpiritValid(param1,param2,true))
         {
            return false;
         }
         var _loc5_:int = int(param3[0]);
         switch(_loc5_)
         {
            case SpiritUtil.HRITAGE_COST_ITEM:
               return this.isItemCostValid(int(param3[1]),int(param3[2]));
            case SpiritUtil.HRITAGE_COST_GOLD:
               return this.isGoldCostValid(int(param3[1]));
            default:
               return false;
         }
      }
      
      private function isItemCostValid(param1:int, param2:int) : Boolean
      {
         var _loc3_:String = ItemManager.getInstance().getItemTemplate(param1.toString()).name;
         var _loc4_:int = int(MainData.getInstance().bagData.userBag.numItems(param1));
         if(_loc4_ < param2)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.81"),_loc3_),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return false;
         }
         return true;
      }
      
      private function isGoldCostValid(param1:int) : Boolean
      {
         var _loc2_:Number = Number(MainData.getInstance().userData.gold_num);
         if(_loc2_ < param1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spirit.82"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return false;
         }
         return true;
      }
   }
}

