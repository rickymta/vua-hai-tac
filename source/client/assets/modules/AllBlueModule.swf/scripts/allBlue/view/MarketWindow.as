package allBlue.view
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.event.DealEvent;
   import allBlue.mediator.MarketMediator;
   import allBlue.util.AllBlueUtil;
   import allBlue.view.component.MarketDealMc;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   
   public class MarketWindow extends PopUpWindow
   {
      
      private var _dealMcArr:Array = [];
      
      private var _dealMcBox:UIBox;
      
      private var _refreshContainer:Sprite;
      
      private var _refreshTimeLabel:Label;
      
      private var _refreshTimeValue:Label;
      
      private var _refreshBtn:Button;
      
      private var _refreshStatusLabel:Label;
      
      private var _surplusContainer:Sprite;
      
      private var _surplusNumLabel:Label;
      
      private var _surplusNumValue:Label;
      
      private var _refreshTimer:CountTimer;
      
      public function MarketWindow()
      {
         super(600,432);
         this.isLive = false;
         AppFacade.instance.registerMediator(new MarketMediator(this));
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:MarketDealMc = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(574,372);
         pane.addChild(_loc1_);
         this._dealMcBox = new UIBox();
         this._dealMcBox.lineMaxChildrenNumber = 3;
         this._dealMcBox.rowMaxChildrenNumber = 2;
         this._dealMcBox.lineSpace = 6;
         this._dealMcBox.rowSpace = 4;
         pane.addChild(this._dealMcBox);
         var _loc2_:int = 0;
         while(_loc2_ < AllBlueUtil.MARKET_DEAL_NUM)
         {
            _loc3_ = new MarketDealMc();
            this._dealMcBox.addChild(_loc3_);
            this._dealMcArr.push(_loc3_);
            _loc3_.dealBtn.addEventListener(MouseEvent.CLICK,this.onDealHandler);
            _loc2_++;
         }
         this._refreshContainer = new Sprite();
         this._refreshContainer.y = this._dealMcBox.height + 8;
         pane.addChild(this._refreshContainer);
         this._refreshContainer.visible = false;
         this._refreshTimeLabel = new Label("市场刷新剩余时间:",TextFormatLib.format_verdana_0xffed89_12px);
         this._refreshContainer.addChild(this._refreshTimeLabel);
         this._refreshTimeValue = new Label("",TextFormatLib.format_0x00f6ff_14px);
         this._refreshTimeValue.x = this._refreshTimeLabel.width;
         this._refreshContainer.addChild(this._refreshTimeValue);
         this._refreshBtn = new Button("刷新",null,70,UIManager.getMultiUISkin("button_big"));
         this._refreshBtn.x = this._refreshTimeValue.width + this._refreshTimeValue.x;
         this._refreshContainer.addChild(this._refreshBtn);
         this._refreshBtn.addEventListener(MouseEvent.CLICK,this.onRefreshHandler);
         this._refreshStatusLabel = new Label("当前不可刷新",TextFormatLib.format_0x00FF00_12px);
         this._refreshStatusLabel.y = this._refreshContainer.y;
         pane.addChild(this._refreshStatusLabel);
         this._refreshStatusLabel.visible = false;
         this._surplusContainer = new Sprite();
         this._surplusContainer.x = 368;
         this._surplusContainer.y = this._refreshContainer.y;
         pane.addChild(this._surplusContainer);
         this._surplusNumLabel = new Label("今日剩余交易次数:",TextFormatLib.format_verdana_0xffed89_12px);
         this._surplusContainer.addChild(this._surplusNumLabel);
         this._surplusNumValue = new Label("",TextFormatLib.format_0x00FF00_14px);
         this._surplusNumValue.x = this._surplusNumLabel.x + this._surplusNumLabel.width;
         this._surplusContainer.addChild(this._surplusNumValue);
         this._refreshTimer = new CountTimer();
         this._refreshTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this._refreshTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountTimerComplete);
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this._refreshTimeValue.text = this._refreshTimer.nextTimeFormat;
      }
      
      private function onCountTimerComplete(param1:Event) : void
      {
         this.updateRefreshView(false);
      }
      
      private function updateRefreshView(param1:Boolean) : void
      {
         this._refreshContainer.visible = param1;
         this._refreshStatusLabel.visible = !param1;
      }
      
      private function onDealHandler(param1:MouseEvent) : void
      {
         var _loc2_:MarketDealMc = param1.target.parent as MarketDealMc;
         this.dispatchEvent(new DealEvent(DealEvent.DEAL_ITEM,_loc2_.getItemTempId));
      }
      
      private function onRefreshHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new DealEvent(DealEvent.REFRESH_ITEM,0));
      }
      
      public function updateDealData(param1:Array, param2:Number, param3:int) : void
      {
         var _loc4_:MarketDealMc = null;
         var _loc5_:Object = null;
         if(param1 == null)
         {
            return;
         }
         var _loc6_:int = 0;
         while(_loc6_ < AllBlueUtil.MARKET_DEAL_NUM)
         {
            _loc4_ = this._dealMcArr[_loc6_];
            _loc5_ = param1[_loc6_];
            _loc4_.updateData(_loc5_.tempId,_loc5_.status);
            _loc6_++;
         }
         if(param2 > 0)
         {
            this._refreshTimer.start(param2);
            this.updateRefreshView(true);
         }
         else
         {
            this._refreshTimer.stop();
            this.updateRefreshView(false);
         }
         var _loc7_:int = AllBlueManager.instance.getDealNum();
         this._surplusNumValue.text = StringUtil.substitute("{0}/{1}",param3,_loc7_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(MarketMediator.NAME);
      }
   }
}

