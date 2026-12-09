package activity.view.win.strideBattle
{
   import activity.manager.ActivityXmlManager;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.activity.view.mc.prize.PromotePrizeItem;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GetStridePrizeWin extends PopUpWindow
   {
      
      public static const WIDTH:int = 646;
      
      public static const HEIGHT:int = 554;
      
      public static const NAME:String = "GetStridePrizeWin";
      
      public static const PRIZE_MAX_NUM:int = 6;
      
      private var _prizeTab:TabPane;
      
      private var _prizeTypeTab:TabPane;
      
      private var _prizeItemPane:ScrollPane;
      
      private var _prizeItemBox:UISprite;
      
      private var _prizeRankLabel:Label;
      
      private var _getPrizeBtn:Button;
      
      private var _selectBg:UISkin;
      
      private var _prizeItemArr:Array = [];
      
      public function GetStridePrizeWin()
      {
         var _loc8_:PromotePrizeItem = null;
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         this._prizeTab = new TabPane([Globalization.getString("ServiceChallenge.49"),Globalization.getString("ServiceChallenge.50")],0,100);
         this._prizeTab.x = 3;
         this._prizeTab.y = 23;
         pane.addChild(this._prizeTab);
         this._prizeTab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         this._prizeTypeTab = new TabPane([Globalization.getString("ServiceChallenge.19"),Globalization.getString("ServiceChallenge.20")],0,80,100,100,UIManager.getMultiUISkin("button2"),0);
         this._prizeTypeTab.x = 205;
         this._prizeTypeTab.y = 60;
         this._prizeTypeTab.Gap = 40;
         pane.addChild(this._prizeTypeTab);
         this._prizeTypeTab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         var _loc2_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc2_.setSize(630,380);
         _loc2_.y = 64;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 120;
         _loc3_.y = 68;
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("ServiceChallenge.51"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc4_.y = 69;
         _loc4_.width = 120;
         _loc4_.autoSize = "center";
         pane.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("ServiceChallenge.52"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc5_.x = 120;
         _loc5_.y = 69;
         _loc5_.width = 480;
         _loc5_.autoSize = "center";
         pane.addChild(_loc5_);
         this._selectBg = UIManager.getUISkin("select_mask");
         this._selectBg.setSize(592,86);
         this._prizeItemPane = new ScrollPane(612,336);
         this._prizeItemPane.x = 10;
         this._prizeItemPane.y = 98;
         pane.addChild(this._prizeItemPane);
         this._prizeItemBox = new UISprite();
         this._prizeItemPane.addToPane(this._prizeItemBox);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc6_.x = 112;
         _loc6_.y = 448;
         _loc6_.setSize(395,28);
         pane.addChild(_loc6_);
         this._prizeRankLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px,null,true);
         this._prizeRankLabel.x = 112;
         this._prizeRankLabel.y = 452;
         this._prizeRankLabel.width = 395;
         this._prizeRankLabel.autoSize = "center";
         pane.addChild(this._prizeRankLabel);
         this._getPrizeBtn = new Button(Globalization.getString("Gl.77"),null,80,UIManager.getMultiUISkin("button_big"));
         this._getPrizeBtn.x = WIDTH - this._getPrizeBtn.width >> 1;
         this._getPrizeBtn.y = 482;
         pane.addChild(this._getPrizeBtn);
         this._getPrizeBtn.mouseEnabled = false;
         this._getPrizeBtn.filters = [FilterLib.enbaleFilter];
         this._getPrizeBtn.addEventListener(MouseEvent.CLICK,this.onGetPrizeHandler);
         var _loc7_:int = 0;
         while(_loc7_ < PRIZE_MAX_NUM)
         {
            _loc8_ = new PromotePrizeItem(_loc7_ + 1);
            _loc8_.y = _loc7_ * 87;
            this._prizeItemBox.addChild(_loc8_);
            this._prizeItemArr.push(_loc8_);
            _loc7_++;
         }
         this.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc3_:String = ServiceChallengeState.getCurWholeProgressState(_loc2_);
         var _loc4_:int = int(MainData.getInstance().serviceChallengeData.group_prize_id);
         var _loc5_:Object = ActivityXmlManager.getGroupPrizeInfoById(_loc2_,_loc4_);
         var _loc6_:int = int(MainData.getInstance().serviceChallengeData.world_prize_id);
         var _loc7_:Object = ActivityXmlManager.getWorldPrizeInfoById(_loc2_,_loc6_);
         var _loc8_:Boolean = Boolean(MainData.getInstance().serviceChallengeData.is_get_group_prize);
         var _loc9_:Boolean = Boolean(MainData.getInstance().serviceChallengeData.is_get_world_prize);
         if(_loc7_ == null)
         {
            PopUpCenter.alertWin(Globalization.getString("ServiceChallenge.82"),null,null,true);
            return;
         }
         if(Boolean(_loc7_.isHasPrize) && !_loc9_)
         {
            this._prizeTab.selectedIndex = _loc7_.atServer;
            this._prizeTypeTab.selectedIndex = _loc7_.atGroup;
         }
         else if(Boolean(_loc5_.isHasPrize) && !_loc8_)
         {
            this._prizeTab.selectedIndex = _loc5_.atServer;
            this._prizeTypeTab.selectedIndex = _loc5_.atGroup;
         }
         else
         {
            if(_loc3_ == ServiceChallengeState.STATE_PROMOTION_INNER)
            {
               this._prizeTab.selectedIndex = 0;
            }
            else
            {
               this._prizeTab.selectedIndex = 1;
            }
            this._prizeTypeTab.selectedIndex = 0;
         }
      }
      
      private function onGetPrizeHandler(param1:MouseEvent) : void
      {
         var prizeXml:XML;
         var prizeId:int = 0;
         var userGrid:int = 0;
         var arr:Array = null;
         var event:MouseEvent = param1;
         if(this._prizeTab.selectedIndex == 0)
         {
            prizeId = int(MainData.getInstance().serviceChallengeData.group_prize_id);
         }
         else if(this._prizeTab.selectedIndex == 1)
         {
            prizeId = int(MainData.getInstance().serviceChallengeData.world_prize_id);
         }
         prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
         userGrid = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(prizeXml.@reward_items != "")
         {
            arr = String(prizeXml.@reward_items).split(",");
            if(userGrid == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.14"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(userGrid < arr.length)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("valueBook.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_SERVICECHALLENGE_PRIZE,prizeId);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_SERVICECHALLENGE_PRIZE,prizeId);
         }
      }
      
      private function onPrizeTabChange(param1:Event) : void
      {
         var _loc10_:PromotePrizeItem = null;
         var _loc2_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc3_:Array = ActivityXmlManager.getPrizeTypeIds(_loc2_,this._prizeTab.selectedIndex,this._prizeTypeTab.selectedIndex);
         if(_loc3_ == null || _loc3_.length == 0)
         {
            return;
         }
         _loc3_.reverse();
         var _loc4_:int = 0;
         while(_loc4_ < PRIZE_MAX_NUM)
         {
            _loc10_ = this._prizeItemArr[_loc4_];
            _loc10_.setPrize(_loc3_[_loc4_],PRIZE_MAX_NUM - _loc4_ + 1);
            _loc4_++;
         }
         var _loc5_:String = ServiceChallengeState.getCurWholeProgressState(_loc2_);
         var _loc6_:int = int(MainData.getInstance().serviceChallengeData.group_prize_id);
         var _loc7_:Object = ActivityXmlManager.getPrizeInfoByIndex(_loc2_,0,this._prizeTypeTab.selectedIndex,_loc6_);
         var _loc8_:int = int(MainData.getInstance().serviceChallengeData.world_prize_id);
         var _loc9_:Object = ActivityXmlManager.getPrizeInfoByIndex(_loc2_,1,this._prizeTypeTab.selectedIndex,_loc8_);
         if(this._prizeTab.selectedIndex == 0)
         {
            this.updatePrizeState(_loc7_,_loc5_,MainData.getInstance().serviceChallengeData.is_get_group_prize);
         }
         else if(this._prizeTab.selectedIndex == 1)
         {
            this.updatePrizeState(_loc9_,_loc5_,MainData.getInstance().serviceChallengeData.is_get_world_prize);
         }
      }
      
      private function updatePrizeState(param1:Object, param2:String, param3:Boolean) : void
      {
         if(param1.isHasPrize)
         {
            this._prizeItemArr[param1.index].addChildAt(this._selectBg,2);
            if(param3)
            {
               if(param2 == ServiceChallengeState.STATE_PROMOTION_INNER || param2 == ServiceChallengeState.STATE_PROMOTION_STRIDE)
               {
                  this._prizeRankLabel.text = Globalization.getString("ServiceChallenge.53");
               }
               else
               {
                  this._prizeRankLabel.text = StringUtil.substitute(Globalization.getString("ServiceChallenge.54"),param1.desc);
               }
               this._getPrizeBtn.text = Globalization.getString("openprize.9");
               this._getPrizeBtn.mouseEnabled = false;
               this._getPrizeBtn.filters = [FilterLib.enbaleFilter];
            }
            else
            {
               this._prizeRankLabel.text = StringUtil.substitute(Globalization.getString("ServiceChallenge.54"),param1.desc);
               this._getPrizeBtn.text = Globalization.getString("Gl.77");
               this._getPrizeBtn.mouseEnabled = true;
               this._getPrizeBtn.filters = [];
            }
            this._prizeItemPane.nowUpdateUI();
            this._prizeItemPane.scrollTo(param1.index / (this._prizeItemArr.length - 1));
         }
         else
         {
            this._selectBg.parent && this._selectBg.parent.removeChild(this._selectBg);
            if(param2 == ServiceChallengeState.STATE_PROMOTION_INNER || param2 == ServiceChallengeState.STATE_PROMOTION_STRIDE)
            {
               this._prizeRankLabel.text = Globalization.getString("ServiceChallenge.53");
            }
            else
            {
               this._prizeRankLabel.text = Globalization.getString("ServiceChallenge.55");
            }
            this._getPrizeBtn.text = Globalization.getString("Gl.77");
            this._getPrizeBtn.mouseEnabled = false;
            this._getPrizeBtn.filters = [FilterLib.enbaleFilter];
         }
      }
      
      public function updateWin() : void
      {
         this._getPrizeBtn.text = Globalization.getString("openprize.9");
         this._getPrizeBtn.mouseEnabled = false;
         this._getPrizeBtn.filters = [FilterLib.enbaleFilter];
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

