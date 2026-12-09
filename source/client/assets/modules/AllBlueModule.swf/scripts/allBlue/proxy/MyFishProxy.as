package allBlue.proxy
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.templates.Template_Fish;
   import game.manager.UrlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.elves.manager.ElvesManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MyFishProxy extends Proxy
   {
      
      public static const NAME:String = "AllBlueFishProxy";
      
      public static const ORDER_FREE:int = 0;
      
      public static const ORDER_BREEDING:int = 1;
      
      public static const ORDER_MATURE:int = 2;
      
      private var _orderDataArr:Array = [];
      
      public function MyFishProxy(param1:Object = null)
      {
         var _loc3_:OrderData = null;
         super(NAME,param1);
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = new OrderData();
            this._orderDataArr.push(_loc3_);
            _loc2_++;
         }
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_STEAL_FISH,this.onStealedBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_WILL_FISH,this.onWilledBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_FISH_ORDER_INFO,this.getOrderInfoBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_FISH_TANK,this.enterFishTankBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_START_CATCH_FISH,this.onStartCatchBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CATCH_FISH,this.onCatchBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHANGE_FISH,this.onChangeBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BREED_FISH,this.onBreedBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_PROTECTED_FISH,this.onOpenProtectedBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_MATURE_FISH,this.onGetFishBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_ORDER_FISH,this.onOpenOrderBack);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_STEAL_FISH,this.onStealedBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_WILL_FISH,this.onWilledBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_FISH_ORDER_INFO,this.getOrderInfoBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_FISH_TANK,this.enterFishTankBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_START_CATCH_FISH,this.onStartCatchBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CATCH_FISH,this.onCatchBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHANGE_FISH,this.onChangeBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BREED_FISH,this.onBreedBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_PROTECTED_FISH,this.onOpenProtectedBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_MATURE_FISH,this.onGetFishBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_ORDER_FISH,this.onOpenOrderBack);
      }
      
      public function get surBreedTimes() : int
      {
         return data.fftimes;
      }
      
      public function get maxBreedTimes() : int
      {
         return data.maxfftimes;
      }
      
      public function get surStealTimes() : int
      {
         return data.tftimes;
      }
      
      public function get surWillTimes() : int
      {
         return data.wftimes;
      }
      
      public function get surWilledTimes() : int
      {
         return data.wfdtimes;
      }
      
      private function setOrderListData() : void
      {
         var _loc4_:OrderData = null;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:int = 0;
         var _loc8_:Date = null;
         var _loc9_:int = 0;
         var _loc1_:Array = data.fishqueue;
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._orderDataArr[_loc3_] as OrderData;
            if(_loc4_ == null)
            {
               break;
            }
            _loc5_ = _loc1_[_loc3_];
            _loc4_.isFirstEnter = false;
            _loc4_.openTimes = _loc5_.qopentimes;
            if(_loc5_.qstatus == 0)
            {
               _loc4_.isOpen = false;
            }
            else
            {
               _loc4_.isOpen = true;
               _loc4_.status = _loc5_.fstatus;
               _loc4_.fishId = _loc5_.fishid;
               _loc4_.prepareFishid = _loc5_.krillid;
               _loc4_.surGetNum = _loc5_.fishnum;
               _loc4_.multiple = 1;
               if(_loc5_.hasOwnProperty("times"))
               {
                  _loc4_.multiple = _loc5_.times;
               }
               for(_loc6_ in _loc5_.krillid)
               {
                  _loc4_.tankFishIds.push(_loc5_.krillid[_loc6_]);
               }
               if(_loc5_.fstatus != ORDER_FREE && _loc5_.fstatus != ORDER_MATURE)
               {
                  _loc4_.fishId = _loc5_.fishid;
                  _loc7_ = TimeManager.getInstance().getTime() / 1000;
                  _loc8_ = TimeManager.setTimezoneOffset(_loc5_.etime * 1000);
                  _loc4_.endTime = _loc8_.time / 1000;
                  _loc4_.cdTime = _loc5_.etime - _loc7_;
                  _loc4_.isProtected = _loc5_.isboot == 0 ? false : true;
                  _loc9_ = AllBlueManager.instance.getWillTimesOrder();
                  _loc4_.surWishedTimes = _loc9_ - _loc5_.wfcount;
               }
            }
            _loc3_++;
         }
      }
      
      public function get orderListData() : Array
      {
         return this._orderDataArr;
      }
      
      public function updateOrderGetnum(param1:int) : void
      {
         var _loc2_:OrderData = this._orderDataArr[param1] as OrderData;
         var _loc3_:Template_Fish = ItemManager.getInstance().getItemTemplate(String(_loc2_.fishId)) as Template_Fish;
         var _loc4_:int = int(_loc3_.getNum);
         _loc2_.surGetNum = _loc4_;
      }
      
      public function getOrderTankFish(param1:int) : Array
      {
         var _loc2_:OrderData = this._orderDataArr[param1] as OrderData;
         return _loc2_.tankFishIds == null ? [] : _loc2_.tankFishIds;
      }
      
      public function getOrderPrepareFishId(param1:int) : int
      {
         var _loc2_:OrderData = this._orderDataArr[param1] as OrderData;
         return _loc2_.prepareFishid;
      }
      
      public function getCatchCostById(param1:int) : int
      {
         var _loc2_:int = AllBlueManager.instance.getCatchBaseGold();
         var _loc3_:int = AllBlueManager.instance.getCatchGrowGold();
         var _loc4_:int = int(MainData.getInstance().userData.vip);
         var _loc5_:VIPData = VIPManager.instance.getVIPDataByVIP(_loc4_);
         var _loc6_:int = int(_loc5_.catchFishFreeTimes);
         var _loc7_:int = int(this._orderDataArr[param1].catchTimes);
         if(_loc6_ - _loc7_ >= 0)
         {
            _loc7_ = 0;
         }
         else
         {
            _loc7_ -= _loc6_;
         }
         return int(_loc2_ + _loc7_ * _loc3_);
      }
      
      public function getCatchTimesById(param1:int) : int
      {
         return this._orderDataArr[param1].catchTimes;
      }
      
      public function getOrderOpenCostById(param1:int) : int
      {
         var _loc6_:int = 0;
         var _loc2_:int = int(this._orderDataArr[param1].openTimes);
         var _loc3_:int = int(MainData.getInstance().userData.vip);
         var _loc4_:VIPData = VIPManager.instance.getVIPDataByVIP(_loc3_);
         var _loc5_:int = int(_loc4_.openSecondOrderFirstTime);
         if(_loc2_ >= _loc5_)
         {
            if(param1 == 1)
            {
               _loc6_ = AllBlueManager.instance.getOpenOrderGold1();
            }
            else if(param1 == 2)
            {
               _loc6_ = AllBlueManager.instance.getOpenOrderGold2();
            }
         }
         else
         {
            _loc6_ = 0;
         }
         return _loc6_;
      }
      
      public function handlerCommand(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_GET_FISH_ORDER_INFO:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_FISH_ORDER_INFO,new SocketCallback(NetConst.RE_GET_FISH_ORDER_INFO));
               break;
            case NoticeConst.CS_ENTER_FISH_TANK:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_FISH_TANK,new SocketCallback(NetConst.RE_ENTER_FISH_TANK,[param2]),param2);
               break;
            case NoticeConst.CS_START_CATCH_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_START_CATCH_FISH,new SocketCallback(NetConst.RE_START_CATCH_FISH,[param2]),param2);
               break;
            case NoticeConst.CS_CATCH_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CATCH_FISH,new SocketCallback(NetConst.RE_CATCH_FISH,[param2]),param2);
               break;
            case NoticeConst.CS_CHANGE_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHANGE_FISH,new SocketCallback(NetConst.RE_CHANGE_FISH,[param2]),param2);
               break;
            case NoticeConst.CS_BREED_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BREED_FISH,new SocketCallback(NetConst.RE_BREED_FISH,[param2]),param2[0],param2[1]);
               break;
            case NoticeConst.CS_OPEN_PROTECTED_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_PROTECTED_FISH,new SocketCallback(NetConst.RE_OPEN_PROTECTED_FISH,[param2]),param2);
               break;
            case NoticeConst.CS_GET_MATURE_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MATURE_FISH,new SocketCallback(NetConst.RE_GET_MATURE_FISH,[param2[0],param2[1]]),param2[0]);
               break;
            case NoticeConst.CS_OPEN_ORDER_FISH:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_ORDER_FISH,new SocketCallback(NetConst.RE_OPEN_ORDER_FISH,[param2]),param2);
         }
      }
      
      private function getOrderInfoBack(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            setData(param1.data);
            this.setOrderListData();
            sendNotification(NoticeConst.SC_GET_FISH_ORDER_INFO);
         }
      }
      
      private function enterFishTankBack(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc6_:* = undefined;
         var _loc7_:OrderData = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data.ret == "ok")
         {
            _loc3_ = param1.data.krillinfo;
            _loc4_ = _loc3_.fishinfo;
            _loc5_ = [];
            for(_loc6_ in _loc4_)
            {
               _loc5_.push(_loc4_[_loc6_]);
            }
            _loc7_ = this._orderDataArr[_loc2_] as OrderData;
            _loc7_.tankFishIds = _loc5_;
            _loc7_.prepareFishid = _loc3_.fish;
            _loc7_.catchTimes = _loc3_.reTimes;
            sendNotification(NoticeConst.SC_ENTER_START_CATCH);
         }
      }
      
      private function onStartCatchBack(param1:SocketDataEvent) : void
      {
         var _loc3_:OrderData = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data.ret == "ok")
         {
            _loc3_ = this._orderDataArr[_loc2_] as OrderData;
            _loc3_.tankFishIds = param1.data.fish;
            sendNotification(NoticeConst.SC_START_CATCH_FISH);
         }
      }
      
      private function onCatchBack(param1:SocketDataEvent) : void
      {
         var _loc3_:OrderData = null;
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc6_:* = undefined;
         var _loc7_:IBasicInterface = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:uint = 0;
         var _loc11_:String = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this.getCatchCostById(_loc2_);
            _loc3_ = this._orderDataArr[_loc2_] as OrderData;
            _loc3_.prepareFishid = param1.data.fish;
            _loc4_ = param1.data.fishinfo;
            _loc5_ = [];
            for(_loc6_ in _loc4_)
            {
               _loc5_.push(_loc4_[_loc6_]);
            }
            _loc3_.tankFishIds = _loc5_;
            _loc3_.catchTimes += 1;
            _loc7_ = ItemManager.getInstance().getItemTemplate(String(param1.data.fish));
            _loc8_ = UrlManager.getAllBlueIMG("fishSmall" + param1.data.fish);
            _loc9_ = _loc7_.name;
            _loc10_ = uint(ItemQualityInfo.getQualityColor(_loc7_.quality));
            _loc11_ = MessageReceive.parseColor(_loc10_);
            _loc12_ = Core.stgW - 260 >> 1;
            _loc13_ = Core.stgH - 210;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("allBlueFish.25"),_loc11_,_loc9_),
               "textFormat":TextFormatLib.format_0xfcff00_18px,
               "point":new Point(_loc12_,_loc13_)
            });
            sendNotification(NoticeConst.SC_CATCH_FISH,{"fishId":param1.data.fish});
         }
         else if(param1.data.ret == "noGold")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.26"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else if(param1.data.ret == "noFish")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.27"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.28"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
      
      private function onChangeBack(param1:SocketDataEvent) : void
      {
         var _loc3_:OrderData = null;
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data.ret == "ok")
         {
            _loc3_ = this._orderDataArr[_loc2_] as OrderData;
            _loc3_.tankFishIds = param1.data.fish;
            _loc3_.catchTimes = 0;
            sendNotification(NoticeConst.SC_CHANGE_FISH);
            _loc4_ = AllBlueManager.instance.getResetKrillGold();
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.29"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
      
      private function onBreedBack(param1:SocketDataEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:OrderData = null;
         var _loc2_:Array = param1.callbackParames[0];
         var _loc3_:int = int(_loc2_[0]);
         var _loc4_:int = int(_loc2_[1]);
         if(param1.data.ret == "ok")
         {
            _loc5_ = AllBlueManager.instance.getDoubleBreedCost();
            if(_loc4_ == 2)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
            }
            --data.fftimes;
            data.fishqueue = param1.data.fishqueue;
            this.setOrderListData();
            _loc6_ = this._orderDataArr[_loc3_] as OrderData;
            _loc6_.isFirstEnter = true;
            sendNotification(NoticeConst.SC_BREED_FISH);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.97"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function onOpenProtectedBack(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:OrderData = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Template_Fish = null;
         var _loc8_:String = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data == "ok")
         {
            _loc3_ = AllBlueManager.instance.getOpenProtectedGold();
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            _loc4_ = this._orderDataArr[_loc2_] as OrderData;
            _loc4_.isProtected = true;
            _loc5_ = TimeManager.getInstance().getTime() / 1000;
            _loc4_.cdTime = _loc4_.endTime - _loc5_;
            _loc6_ = _loc4_.fishId.toString();
            _loc7_ = ItemManager.getInstance().getItemTemplate(_loc6_) as Template_Fish;
            _loc8_ = _loc7_.name;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("allBlueFish.30"),_loc8_),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            sendNotification(NoticeConst.SC_OPEN_PROTECTED_FISH);
         }
      }
      
      private function onGetFishBack(param1:SocketDataEvent) : void
      {
         var _loc4_:OrderData = null;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:int = 0;
         var _loc8_:Item = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(param1.data.ret == "nofish")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.31"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(param1.data.ret == "ok")
         {
            _loc4_ = this._orderDataArr[_loc2_] as OrderData;
            if(_loc2_ != 0)
            {
               _loc4_.isOpen = false;
            }
            else
            {
               _loc4_.status = 0;
            }
            _loc4_.fishId = 0;
            _loc4_.catchTimes = 0;
            _loc4_.wishedTimes = 0;
            _loc5_ = param1.data.bag;
            for(_loc6_ in _loc5_)
            {
               _loc8_ = ItemFactory.creatItem(_loc5_[_loc6_]);
               MainData.getInstance().bagData.setGridItem(_loc6_,_loc8_);
            }
            _loc7_ = int(param1.data.item.item_template_id);
            sendNotification(NoticeConst.SC_GET_MATURE_FISH,{
               "fishId":_loc7_,
               "orderId":_loc2_,
               "itemInfo":param1.data.item
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.15"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
      
      private function onOpenOrderBack(param1:SocketDataEvent) : void
      {
         var _loc3_:OrderData = null;
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data == "ok")
         {
            _loc3_ = this._orderDataArr[_loc2_] as OrderData;
            _loc3_.isOpen = true;
            _loc3_.status = 0;
            _loc3_.fishId = 0;
            _loc3_.catchTimes = 0;
            if(!ElvesManager.getInstance().isOpenFish())
            {
               if(_loc2_ == 1)
               {
                  _loc4_ = this.getOrderOpenCostById(1);
               }
               else if(_loc2_ == 2)
               {
                  _loc4_ = AllBlueManager.instance.getOpenOrderGold2();
               }
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
            }
            ++_loc3_.openTimes;
            sendNotification(NoticeConst.SC_OPEN_ORDER_FISH);
         }
      }
      
      private function onStealedBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:OrderData = null;
         if(param1.data.ret == "ok")
         {
            _loc2_ = param1.data.res;
            _loc3_ = int(_loc2_.uid);
            _loc4_ = int(MainData.getInstance().userData.uid);
            if(_loc3_ == _loc4_)
            {
               _loc5_ = int(_loc2_.queueId);
               _loc6_ = int(_loc2_.tfcount);
               _loc7_ = this._orderDataArr[_loc5_] as OrderData;
               _loc7_.surGetNum -= _loc6_;
               sendNotification(NoticeConst.SC_STEALED_FISH);
            }
         }
      }
      
      private function onWilledBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:OrderData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(param1.data.ret == "ok")
         {
            _loc2_ = param1.data.res;
            _loc3_ = int(_loc2_.uid);
            _loc4_ = int(MainData.getInstance().userData.uid);
            if(_loc3_ == _loc4_)
            {
               --data.wfdtimes;
               _loc5_ = int(_loc2_.queueId);
               _loc6_ = this._orderDataArr[_loc5_] as OrderData;
               _loc7_ = AllBlueManager.instance.getWillReduceTime();
               _loc6_.endTime -= _loc7_;
               _loc8_ = TimeManager.getInstance().getTime() / 1000;
               _loc6_.cdTime = _loc6_.endTime - _loc8_;
               if(_loc6_.cdTime <= 0)
               {
                  _loc6_.status = 2;
               }
               else
               {
                  --_loc6_.surWishedTimes;
                  if(_loc6_.surWishedTimes <= 0)
                  {
                     _loc6_.surWishedTimes = 0;
                  }
               }
               sendNotification(NoticeConst.SC_WILLED_FISH);
            }
         }
      }
   }
}

