package scorechangegoods.proxy
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.bag.BagData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ChangeGoodsProxy extends Proxy
   {
      
      public static var NAME:String = "ChangeGoodsProxy";
      
      public var point:int = 0;
      
      private var requsting:Boolean = false;
      
      private var count:int = 0;
      
      private var count2:int = 0;
      
      private const goodsesDic:Dictionary = new Dictionary();
      
      public function ChangeGoodsProxy(param1:String = null, param2:Object = null)
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         super(param1,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHANGE_GOODS_GET,this.onGetPoint);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHANGE_GOODS_BUY,this.onExchange);
         var _loc3_:Array = XmlManager.jieri_shop.children()[0].@exchange_items.split(",");
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.split("|");
            this.goodsesDic[int(_loc5_[0])] = _loc5_[1];
         }
      }
      
      public function init() : void
      {
      }
      
      public function getPoint() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHANGE_GOODS_GET,new SocketCallback(NetConst.RE_CHANGE_GOODS_GET));
      }
      
      public function exchange(param1:int, param2:int) : void
      {
         var it:IBasicInterface;
         var text:String;
         var onOK:Function = null;
         var goodsId:int = param1;
         var count:int = param2;
         onOK = function():void
         {
            if(!checkAndAlertRequsting(goodsId))
            {
               return;
            }
            var _loc1_:BagData = MainData.getInstance().bagData.userBag;
            var _loc2_:Array = [];
            var _loc3_:Object = new Object();
            _loc3_.itemTempId = goodsId;
            _loc3_.num = count;
            _loc2_.push(_loc3_);
            if(_loc1_.checkBagIsFull(_loc2_))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("valueBook.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            requsting = true;
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHANGE_GOODS_BUY,new SocketCallback(NetConst.RE_CHANGE_GOODS_BUY,[goodsId,count]),goodsId,count);
         };
         if(!this.checkAndAlertRequsting(goodsId))
         {
            return;
         }
         it = ItemManager.getInstance().getItemTemplate(goodsId.toString());
         text = StringUtil.substitute(Globalization.getString("change.3"),it.name);
         PopUpCenter.confirmWin(text,onOK,null,0,true);
      }
      
      private function checkAndAlertRequsting(param1:int) : Boolean
      {
         if(this.requsting)
         {
            return false;
         }
         if(this.point < int(this.goodsesDic[param1]))
         {
            PopUpCenter.alertWin(Globalization.getString("change.2"),null,null,true);
            return false;
         }
         return true;
      }
      
      private function onExchange(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:Object = null;
         var _loc6_:Item = null;
         var _loc7_:String = null;
         var _loc8_:Point = null;
         this.point -= int(this.goodsesDic[param1.callbackParames[0]]) * param1.callbackParames[1];
         var _loc2_:Boolean = true;
         for(_loc3_ in param1.data.items)
         {
            _loc5_ = param1.data.items[_loc3_];
            _loc6_ = ItemFactory.creatItem(_loc5_);
            _loc6_.name;
            _loc6_.item_num;
            if(MainData.getInstance().bagData.available)
            {
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc6_);
            }
            if(_loc2_)
            {
               _loc7_ = StringUtil.substitute(Globalization.getString("change.11"),_loc6_.name,param1.callbackParames[1]);
               _loc8_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc7_,
                  "point":_loc8_
               });
               _loc2_ = false;
            }
         }
         _loc4_ = PopUpCenter.getWinByName("ChangeGoodsInput");
         _loc4_ && _loc4_.close();
         this.facade.sendNotification(NoticeConst.SC_CHANGE_GOODS_BUY,this.point);
         this.requsting = false;
      }
      
      private function onGetPoint(param1:SocketDataEvent) : void
      {
         this.point = param1.data.point as int;
         sendNotification(NoticeConst.SC_CHANGE_GOODS_GET,param1.data);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHANGE_GOODS_GET,this.onGetPoint);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHANGE_GOODS_BUY,this.onExchange);
         super.onRemove();
      }
   }
}

