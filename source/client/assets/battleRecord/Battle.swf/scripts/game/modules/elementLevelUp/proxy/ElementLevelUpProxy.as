package game.modules.elementLevelUp.proxy
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.bag.BagsData;
   import game.items.ItemManager;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.NumberOfImageGenerater;
   
   public class ElementLevelUpProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.elementLevelUp.proxy.ElementLevelUpProxy";
      
      private var _buyNumDic:Dictionary = new Dictionary();
      
      private var _elementExp:int;
      
      public function ElementLevelUpProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ELEMENT_FUSE,this.onfuseHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ELEMENT_FUSE_ALL,this.onfuseAllHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_POUR_EXP_TO_ELEMENT,this.pourExpResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BUY_ELEMENT_EXP,this.buyExpResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ELEMENT_BUYNUM,this.getBuyNumResult);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ELEMENT_FUSE,this.onfuseHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ELEMENT_FUSE_ALL,this.onfuseAllHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_POUR_EXP_TO_ELEMENT,this.pourExpResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BUY_ELEMENT_EXP,this.buyExpResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ELEMENT_BUYNUM,this.getBuyNumResult);
      }
      
      private function sendChange(param1:int) : void
      {
         if(param1 != 0)
         {
            this.sendNotification(NoticeConst.ELEMENT_FUSE_CHANGE,param1);
         }
      }
      
      public function getBuyNums() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ELEMENT_BUYNUM,new SocketCallback(NetConst.RE_ELEMENT_BUYNUM));
      }
      
      private function getBuyNumResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            this._elementExp = _loc2_.exp;
            for(_loc3_ in _loc2_.times)
            {
               this._buyNumDic[_loc3_] = _loc2_.times[_loc3_];
            }
            sendNotification(NoticeConst.SC_BUY_ELEMENT_NUMS);
         }
      }
      
      public function fuseElement(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ELEMENT_FUSE,new SocketCallback(NetConst.RE_ELEMENT_FUSE,[param1,param2,param3]),param1,param2);
      }
      
      private function onfuseHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:ElementItem = null;
         var _loc5_:int = 0;
         var _loc6_:ElementItem = null;
         var _loc7_:int = 0;
         if(param1.error != "ok")
         {
            throw new Error("fuse error!");
         }
         var _loc2_:BagsData = MainData.getInstance().bagData;
         if(param1.data == true)
         {
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = ItemManager.getInstance().getItemInstanceByID(_loc3_) as ElementItem;
            _loc5_ = int(param1.callbackParames[0]);
            _loc6_ = ItemManager.getInstance().getItemInstanceByID(_loc5_) as ElementItem;
            _loc6_.exp += _loc4_.exp + _loc4_.baseExp;
            _loc2_.setGridItem(_loc2_.userBag.getItemGid(_loc4_),null);
            sendNotification(NoticeConst.SC_ELEMENT_FUSE);
            sendNotification(NoticeConst.SC_ELEMENT_BAG_UPDATE_FUSE,true);
            _loc7_ = int(param1.callbackParames[2]);
            this.sendChange(_loc7_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("element.19")});
         }
      }
      
      public function fuseAllHandler(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ELEMENT_FUSE_ALL,new SocketCallback(NetConst.RE_ELEMENT_FUSE_ALL,[param1,param2]),param1);
      }
      
      private function onfuseAllHandler(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:ElementItem = null;
         var _loc7_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:game.items.framework.items.Item = null;
         var _loc10_:game.items.framework.items.Item = null;
         if(param1.error != "ok")
         {
            throw new Error("fuse All error!");
         }
         if(param1.data == false)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("element.19")});
            return;
         }
         var _loc2_:BagsData = MainData.getInstance().bagData;
         var _loc3_:Array = [];
         for(_loc4_ in param1.data.bag_modify)
         {
            _loc9_ = _loc2_.getGridItem(_loc4_);
            if(_loc9_)
            {
               _loc3_.push(_loc9_.item_id);
            }
         }
         _loc5_ = int(param1.callbackParames[0]);
         _loc6_ = ItemManager.getInstance().getItemInstanceByID(_loc5_) as ElementItem;
         _loc6_.exp = int(param1.data.fuse_item);
         sendNotification(NoticeConst.SC_ELEMENT_FUSE_ALL,_loc3_);
         for(_loc7_ in param1.data.bag_modify)
         {
            _loc10_ = ItemFactory.creatItem(param1.data.bag_modify[_loc7_]);
            _loc2_.setGridItem(_loc7_,_loc10_);
         }
         sendNotification(NoticeConst.SC_ELEMENT_BAG_UPDATE_FUSE,true);
         _loc8_ = int(param1.callbackParames[1]);
         this.sendChange(_loc8_);
      }
      
      public function pourExp(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_POUR_EXP_TO_ELEMENT,new SocketCallback(NetConst.SC_POUR_EXP_TO_ELEMENT,[param1,param2]),param1);
      }
      
      private function pourExpResult(param1:SocketDataEvent) : void
      {
         if(!param1.data.levelup_success)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("gem.14")});
            return;
         }
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:ElementItem = ItemManager.getInstance().getItemInstanceByID(_loc2_) as ElementItem;
         _loc3_.exp += int(param1.data.cost_exp);
         sendNotification(NoticeConst.SC_ELEMENT_BAG_UPDATE_FUSE,false);
         this._elementExp -= int(param1.data.cost_exp);
         sendNotification(NoticeConst.SC_ELEMENT_AUTO_POUR);
         var _loc4_:int = int(param1.callbackParames[1]);
         this.sendChange(_loc4_);
      }
      
      public function buyExp(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_ELEMENT_EXP,new SocketCallback(NetConst.SC_BUY_ELEMENT_EXP,[param1.needGold,param1.getExp,param1.gradeId]),param1.gradeId);
      }
      
      private function buyExpResult(param1:SocketDataEvent) : void
      {
         var _removeTC:Function;
         var data:Object = null;
         var key:* = undefined;
         var num:Bitmap = null;
         var event:SocketDataEvent = param1;
         var needGold:int = int(event.callbackParames[0]);
         var getExp:int = int(event.callbackParames[1]);
         var grade:int = int(event.callbackParames[2]);
         if(event.error == "ok")
         {
            _removeTC = function():void
            {
               num.parent && num.parent.removeChild(num);
            };
            if(grade == 1)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - needGold;
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            }
            data = event.data;
            this._elementExp = int(data.exp);
            for(key in data.times)
            {
               this._buyNumDic[key] = data.times[key];
            }
            sendNotification(NoticeConst.SC_BUY_ELEMENT_EXP);
            num = Core.topView.addChild(new Bitmap(NumberOfImageGenerater.generate(getExp,NumberOfImageGenerater.TYPE_LU,0,true))) as Bitmap;
            num.x = Core.stgW - num.width >> 1;
            num.y = (Core.stgH - num.height >> 1) - 100;
            TweenLite.to(num,2,{
               "y":num.y - 40,
               "delay":0.5,
               "alpha":0,
               "onComplete":_removeTC
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.29"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getNumsByType(param1:int) : int
      {
         if(this._buyNumDic.hasOwnProperty(param1))
         {
            return this._buyNumDic[param1];
         }
         return 0;
      }
      
      public function get elementExp() : int
      {
         return this._elementExp;
      }
   }
}

