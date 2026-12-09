package rondombox.proxy
{
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.window.ConfirmWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import rondombox.view.RondomBoxGoodsComp;
   import util.Globalization;
   
   public class RondomBoxProxy extends Proxy
   {
      
      public static var NAME:String = "rondombox.proxy.RondomBoxProxy";
      
      public var greenId:int;
      
      public var purpleId:int;
      
      public var orangeId:int;
      
      public var exchangeCount:int;
      
      public const rondomBoxId:int = 4;
      
      public var config:XML;
      
      public var alertGold:Boolean = false;
      
      public const keyNames:Array;
      
      public const boxNames:Array;
      
      public function RondomBoxProxy()
      {
         var arr:Array = null;
         this.keyNames = [Globalization.getString("rondombox.14"),Globalization.getString("rondombox.15"),Globalization.getString("rondombox.16")];
         this.boxNames = [Globalization.getString("rondombox.6"),Globalization.getString("rondombox.7"),Globalization.getString("rondombox.8")];
         super(NAME,null);
         this.config = XmlManager.chrismasWelfare.chrismasWelfare.(@type == rondomBoxId)[0];
         arr = this.config.@item.toString().split(",");
         this.greenId = int(arr[0].split("|")[0]);
         this.purpleId = int(arr[1].split("|")[0]);
         this.orangeId = int(arr[2].split("|")[0]);
      }
      
      public function open(param1:int, param2:int, param3:int, param4:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_FIREWORKS,this.onOpen);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_FIREWORKS,new SocketCallback(NetConst.RE_EXCHANGE_FIREWORKS,[param3,param2,param1,param4]),4,param2 + 1,[1,param1,1]);
      }
      
      private function onOpen(param1:SocketDataEvent) : void
      {
         var bagInfo:Object;
         var step2:Function = null;
         var key:* = undefined;
         var item:Object = null;
         var it:Item = null;
         var evt:SocketDataEvent = param1;
         step2 = function():void
         {
            var _loc2_:Vector.<Vector.<String>> = null;
            var _loc3_:* = undefined;
            sendNotification(NoticeConst.RONDOM_BOX_SHOW_OPEN_END,evt.callbackParames[1]);
            var _loc1_:Array = [];
            if(evt.data != "err" && Boolean(evt.data.reward))
            {
               _loc2_ = new Vector.<Vector.<String>>();
               for each(_loc3_ in evt.data.reward)
               {
                  _loc2_[_loc2_.length] = Vector.<String>([_loc3_.item_template_id.toString(),_loc3_.item_num.toString()]);
               }
               PopUpCenter.addPopUp("RondomBoxReward",new RondomBoxGoodsComp(_loc2_),true,true);
            }
            sendNotification(NoticeConst.RE_RONDOM_BOX_OPEN);
         };
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_FIREWORKS,this.onOpen);
         if(evt.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.25"))});
            sendNotification(NoticeConst.RE_RONDOM_BOX_OPEN);
            return;
         }
         if(evt.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.24"))});
            sendNotification(NoticeConst.RE_RONDOM_BOX_OPEN);
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - evt.callbackParames[0];
         bagInfo = evt.data != "err " ? evt.data.baginfo : null;
         if(bagInfo)
         {
            for(key in bagInfo)
            {
               item = bagInfo[key];
               it = ItemFactory.creatItem(item);
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(key,it);
               }
            }
         }
         if(evt.callbackParames[3])
         {
            sendNotification(NoticeConst.RONDOM_BOX_SHOW_OPEN_MORE,evt.callbackParames[1]);
            setTimeout(step2,1000);
         }
         else
         {
            sendNotification(NoticeConst.RONDOM_BOX_SHOW_OPEN_SINGLE,evt.callbackParames[1]);
            setTimeout(step2,1000);
         }
      }
      
      public function exchange(param1:int, param2:int, param3:int) : void
      {
         if(isNaN(param2) || param2 <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.22"))});
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_FIREWORKS,this.onExchange);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_FIREWORKS,new SocketCallback(NetConst.RE_EXCHANGE_FIREWORKS,[param3]),4,param1 + 1,[2,param2,1]);
      }
      
      public function onExchange(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_FIREWORKS,this.onExchange);
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.24"))});
            return;
         }
         if(param1.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.28"))});
            sendNotification(NoticeConst.RE_RONDOM_BOX_OPEN);
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("rondombox.19")});
         var _loc2_:Object = param1.data.baginfo;
         if(_loc2_)
         {
            for(_loc3_ in _loc2_)
            {
               _loc4_ = _loc2_[_loc3_];
               _loc5_ = ItemFactory.creatItem(_loc4_);
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(_loc3_,_loc5_);
               }
            }
         }
         sendNotification(NoticeConst.RE_RONDOM_BOX_OPEN);
      }
      
      public function showExchangeWindow(param1:int, param2:int) : void
      {
      }
      
      public function keyPrice(param1:int, param2:int) : int
      {
         var _loc3_:int = int(this.config.@costGold);
         var _loc4_:int = 1;
         var _loc5_:Array = this.config.@exchangeItem.toString().split("|");
         var _loc6_:int = 0;
         while(_loc6_ < param1)
         {
            _loc4_ *= int(_loc5_[_loc6_]);
            _loc6_++;
         }
         return _loc4_ * _loc3_ * param2;
      }
      
      public function priceForKey(param1:int, param2:int) : int
      {
         var _loc3_:int = int(this.config.@costGold);
         var _loc4_:int = 1;
         var _loc5_:Array = this.config.@exchangeItem.toString().split("|");
         var _loc6_:int = 0;
         while(_loc6_ < param1)
         {
            _loc4_ *= int(_loc5_[_loc6_]);
            _loc6_++;
         }
         return param2 / (_loc4_ * _loc3_);
      }
      
      public function costKey(param1:int, param2:int) : int
      {
         var _loc3_:Array = this.config.@exchangeItem.toString().split("|");
         return int(_loc3_[param1 - 1]) * param2;
      }
      
      public function openBox(param1:int, param2:int, param3:Boolean = false) : void
      {
         var needGold:int = 0;
         var dt:Array = null;
         var pop:ConfirmWindow = null;
         var go:Function = null;
         var count:int = param1;
         var _type:int = param2;
         var byBatch:Boolean = param3;
         go = function():void
         {
            sendNotification(NoticeConst.CS_RONDOM_BOX_OPEN,{
               "type":_type,
               "count":count,
               "gold":needGold,
               "byBatch":byBatch
            });
         };
         var needs:Array = this.openNeed(count,_type);
         var costKey:int = int(needs[0]);
         needGold = int(needs[1]);
         if(needGold > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.18"),this.keyNames[_type],needGold)});
            return;
         }
         if(needGold)
         {
            pop = PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("rondombox.10"),this.costLang(costKey,_type,needGold),count,this.boxNames[_type]),go,null,0,true);
         }
         else
         {
            go();
         }
      }
      
      public function openNeed(param1:int, param2:int) : Array
      {
         var _loc3_:Array = this.config.@item.toString().split(",");
         var _loc4_:int = int(MainData.getInstance().bagData.userBag.numItems(int(_loc3_[param2].split("|")[0])));
         var _loc5_:int = Math.min(param1,_loc4_);
         var _loc6_:int = this.keyPrice(param2,param1 - _loc5_);
         return [_loc5_,_loc6_];
      }
      
      public function conrrectCount(param1:TextInput) : void
      {
         var _loc2_:Number = Number(param1.text);
         var _loc3_:int = int(_loc2_);
         if(isNaN(_loc2_))
         {
            param1.text = String(_loc2_ = _loc3_ = 1);
         }
         if(Math.floor(_loc2_) != _loc2_)
         {
            param1.text = String(_loc2_ = _loc3_ = Math.floor(_loc2_));
         }
         if(_loc2_ < 1)
         {
            param1.text = String(_loc2_ = _loc3_ = 1);
         }
         if(_loc2_ > 100)
         {
            param1.text = String(_loc2_ = _loc3_ = 100);
         }
         param1.text = String(int(_loc2_ = _loc3_));
      }
      
      public function costLang(param1:int, param2:int, param3:int) : String
      {
         var _loc4_:Array = [];
         if(param1 > 0)
         {
            _loc4_.push(StringUtil.substitute(Globalization.getString("rondombox.27"),param1,this.keyNames[param2]));
         }
         if(param3 > 0)
         {
            _loc4_.push(StringUtil.substitute(Globalization.getString("rondombox.17"),param3));
         }
         return _loc4_.join("、");
      }
   }
}

