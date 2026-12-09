package peakedness.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class WorldpeakfriendWindow extends UISprite
   {
      
      public static const WORLDPEAKFRIENDWINDOW:String = "WORLDPEAKFRIENDWINDOW";
      
      private var rechargeText:Label;
      
      private var rechargeOutText:Label;
      
      private var sc:ScrollPane;
      
      private var sprite:UISprite;
      
      private var box:UIBox;
      
      public var hasGrade:int;
      
      public var _exchangeWin:WorldPeakFirendPrizeExchangeWin;
      
      public function WorldpeakfriendWindow()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(560,445);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("peakednessModule.29"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc2_.x = 15;
         _loc2_.y = 10;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("peakednessModule.30"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc3_.x = 15;
         _loc3_.y = 30;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("peakednessModule.31"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc4_.x = 15;
         _loc4_.y = 50;
         addChild(_loc4_);
         this.rechargeOutText = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.rechargeOutText.x = 200;
         this.rechargeOutText.y = 70;
         addChild(this.rechargeOutText);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_10");
         _loc5_.x = 10;
         _loc5_.y = 95;
         _loc5_.setSize(536,335);
         addChild(_loc5_);
         this.sc = new ScrollPane(540,328);
         this.sc.y = 100;
         addChild(this.sc);
         this.sprite = new UISprite();
         this.sprite.x = 10;
         this.sprite.y = -10;
         this.sc.addToPane(this.sprite);
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 3;
         this.box.rowSpace = 10;
         this.box.lineSpace = 10;
         this.sprite.addChild(this.box);
         this._exchangeWin = new WorldPeakFirendPrizeExchangeWin();
         this._exchangeWin.confirmExchange = this.confirmExchangeHandler;
      }
      
      private function confirmExchangeHandler(param1:int, param2:Point, param3:int) : void
      {
         var xml:XML = null;
         var exchangeId:int = param1;
         var itemPoint:Point = param2;
         var exchangeNum:int = param3;
         xml = XmlManager.peak_honor_shop.elements().(@id == exchangeId && @type == 3)[0];
         if(this.hasGrade < int(xml.@cost_num) * exchangeNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakednessModule.27"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this.dispatchEvent(new BaseEvent(WORLDPEAKFRIENDWINDOW,[exchangeId,itemPoint,exchangeNum]));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:WorldpeakfriendItem = null;
         this.hasGrade = int(param1[0]);
         this.rechargeOutText.text = StringUtil.substitute(Globalization.getString("peakednessModule.28"),param1[0]);
         var _loc2_:Array = this.getArrItem(param1[1]);
         _loc2_.sortOn("show_sequence",Array.NUMERIC);
         this.box.clearAllChild(this.box);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new WorldpeakfriendItem();
            _loc4_.setdata(_loc2_[_loc3_]);
            _loc4_.getBtn.addEventListener(MouseEvent.CLICK,this.itemHandler);
            this.box.addChild(_loc4_);
            _loc3_++;
         }
         this.box.refresh();
      }
      
      private function itemHandler(param1:MouseEvent) : void
      {
         var _loc2_:WorldpeakfriendItem = WorldpeakfriendItem(param1.target.parent);
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
         {
            if(_loc2_.type == 0)
            {
               PopUpCenter.addPopUp(WorldPeakFirendPrizeExchangeWin.NAME,this._exchangeWin,true,true);
               this._exchangeWin.setExchangeData(_loc2_.itemId,this.hasGrade);
            }
            else
            {
               if(_loc2_.times <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("peakednessModule.15"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               PopUpCenter.addPopUp(WorldPeakFirendPrizeExchangeWin.NAME,this._exchangeWin,true,true);
               this._exchangeWin.setExchangeData(_loc2_.itemId,this.hasGrade,_loc2_.times);
            }
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("peakednessModule.16"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function getArrItem(param1:Object) : Array
      {
         var k:* = undefined;
         var xml:XML = null;
         var data:Object = param1;
         var arr:Array = [];
         for(k in data)
         {
            xml = XmlManager.peak_honor_shop.elements().(@id == k && @type == 3)[0];
            arr.push({
               "id":k,
               "item_id":String(xml.@item_id),
               "cost_num":int(xml.@cost_num),
               "exchange_limit_type":int(xml.@exchange_limit_type),
               "exchange_limit_time":int(xml.@exchange_limit_time) - data[k],
               "show_sequence":int(xml.@show_sequence)
            });
         }
         return arr;
      }
   }
}

