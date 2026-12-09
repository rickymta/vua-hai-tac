package view
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseGoldNoticeData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mediator.SetUpCostMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SetUpCostNoticeWin extends PopUpWindow
   {
      
      private var btn_selectAll:CheckBox;
      
      private var box:ScrollPane;
      
      private var btn_saveSetUp:Button;
      
      private var tabsHash:Dictionary;
      
      private var arr:Array;
      
      public function SetUpCostNoticeWin()
      {
         super(376,368);
         setTitleImageData(AssetManager.getImgData("setUpCost_title"));
         var _loc1_:UISkin = UIManager.getUISkin("setUpCost_bg");
         _loc1_.x = 2;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("train_bg");
         _loc1_.setSize(346,244);
         _loc1_.x = 12;
         _loc1_.y = 38;
         pane.addChild(_loc1_);
         this.btn_selectAll = new CheckBox(Globalization.getString("bag.66"),TextFormatLib.format_0xebce82_12px);
         this.btn_selectAll.x = 30;
         this.btn_selectAll.y = 18;
         pane.addChild(this.btn_selectAll);
         var _loc2_:Label = new Label(Globalization.getString("bag.67"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 106;
         _loc2_.y = 16;
         pane.addChild(_loc2_);
         this.box = new ScrollPane(335,234);
         this.box.x = 16;
         this.box.y = 45;
         pane.addChild(this.box);
         this.btn_saveSetUp = new Button(Globalization.getString("copy.82"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_saveSetUp.setTextOffset(0,-1);
         this.btn_saveSetUp.x = 142;
         this.btn_saveSetUp.y = 302;
         pane.addChild(this.btn_saveSetUp);
         this.btn_selectAll.addEventListener(MouseEvent.CLICK,this.selectAllHandler);
         this.btn_saveSetUp.addEventListener(MouseEvent.CLICK,this.saveSetHandler);
         AppFacade.instance.registerMediator(new SetUpCostMediator(this));
         this.mouseEnabled = false;
         this.mouseChildren = false;
      }
      
      private function selectAllHandler(param1:MouseEvent) : void
      {
         this.selectAll(this.btn_selectAll.isCheck);
      }
      
      public function initBox(param1:CloseGoldNoticeData) : void
      {
         var _loc6_:CheckBox = null;
         this.tabsHash = this.tabsHash || new Dictionary();
         this.arr = param1.data.slice();
         var _loc2_:XMLList = XmlManager.getXml("tishishezhi").children();
         var _loc3_:int = _loc2_.length();
         var _loc4_:Boolean = true;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = this.tabsHash[int(_loc2_[_loc5_].@id)];
            if(!_loc6_)
            {
               _loc6_ = new CheckBox(_loc2_[_loc5_].@name,TextFormatLib.format_0xebce82_12px);
               _loc6_.name = String(_loc2_[_loc5_].@id);
               _loc6_.x = _loc5_ % 2 == 0 ? 0 : 180;
               _loc6_.y = int(_loc5_ / 2) * 30;
               this.box.addToPane(_loc6_);
               this.tabsHash[int(_loc2_[_loc5_].@id)] = _loc6_;
               _loc6_.addEventListener(MouseEvent.CLICK,this.clickRadioHandler);
            }
            _loc6_.isCheck = param1.isCloseGoldNotice(int(_loc2_[_loc5_].@id));
            if(!_loc6_.isCheck)
            {
               _loc4_ = false;
            }
            _loc5_++;
         }
         this.btn_selectAll.isCheck = _loc4_;
         this.mouseEnabled = true;
         this.mouseChildren = true;
      }
      
      private function clickRadioHandler(param1:MouseEvent) : void
      {
         this.arr = MainData.getInstance().closeGoldNoticeData.setDataCloseGoldNotic(int(param1.currentTarget.name),param1.currentTarget.isCheck,this.arr);
      }
      
      private function saveSetHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,this.arr);
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("copy.85"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      public function updateTabState(param1:int, param2:Boolean) : void
      {
         CheckBox(this.tabsHash[param1]).isCheck = param2;
      }
      
      private function selectAll(param1:Boolean) : *
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:CheckBox = null;
         var _loc2_:int = 0;
         for(_loc3_ in this.tabsHash)
         {
            _loc6_ = this.tabsHash[_loc3_];
            if(_loc6_)
            {
               _loc6_.isCheck = param1;
            }
            _loc2_ = int(_loc3_) > _loc2_ ? int(_loc3_) : _loc2_;
         }
         _loc4_ = Math.ceil(_loc2_ / 32);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            if(param1)
            {
               this.arr[_loc5_] = ~0;
            }
            else
            {
               this.arr[_loc5_] = 0;
            }
            _loc5_++;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,this.arr);
      }
      
      override public function get posHeight() : Number
      {
         return 380;
      }
   }
}

