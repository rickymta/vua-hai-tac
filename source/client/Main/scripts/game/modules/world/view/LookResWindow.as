package game.modules.world.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.GpButton;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class LookResWindow extends PopUpWindow
   {
      
      public var btnLook:Button;
      
      public var bgUI:UISkin;
      
      public var btnPanel:UISprite;
      
      public function LookResWindow()
      {
         super(476,192);
         this.init();
      }
      
      private function init() : void
      {
         this.bgUI = UIManager.getUISkin("pane_bg_light");
         this.bgUI.setSize(456,117);
         addChildToPane(this.bgUI);
         this.btnPanel = new UISprite();
         addChildToPane(this.btnPanel);
         this.btnLook = new Button(Globalization.getString("resEnter"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         addChildToPane(this.btnLook);
         this.btnPanel.x = 20;
         this.btnPanel.y = 15;
         this.btnLook.x = 202;
         this.btnLook.y = 120;
         this.bgUI.x = 5;
         this.bgUI.y = -1;
         this.btnLook.addEventListener(MouseEvent.CLICK,this.clickBtnLook);
      }
      
      private function clear() : void
      {
         while(this.btnPanel.numChildren)
         {
            UISprite(this.btnPanel.removeChildAt(0)).dispose();
         }
      }
      
      override public function show(param1:Object) : void
      {
         var _loc5_:XML = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:GpButton = null;
         this.clear();
         var _loc2_:int = int(WordMapUtil.getTownForPort(MainData.getInstance().userData.curSeaPort).@townId);
         var _loc3_:XML = WordMapUtil.getSeaPortItem(MainData.getInstance().userData.curSeaPort);
         var _loc4_:Array = [];
         for each(_loc5_ in XmlManager.seaPortConf)
         {
            if(_loc5_.@townId == _loc2_ && _loc5_.@type != 103)
            {
               _loc4_.push(_loc5_);
            }
         }
         _loc6_ = Guid.getUID();
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc8_ = "btn_lookRes_" + _loc4_[_loc7_].@type;
            _loc9_ = new GpButton(UIManager.getMultiUISkin(_loc8_),_loc6_);
            this.btnPanel.addChild(_loc9_);
            _loc9_.x = _loc7_ * 110;
            _loc9_.name = _loc4_[_loc7_].@portId;
            _loc9_.addEventListener(ButtonEvent.Button_turnOn,this.selectChange);
            if(int(_loc9_.name) == MainData.getInstance().userData.curSeaPort || _loc7_ == 0)
            {
               _loc9_.isCheck = true;
            }
            _loc7_++;
         }
      }
      
      private function selectChange(param1:Event) : void
      {
         var _loc2_:int = int(param1.currentTarget.name);
         this.title = XmlManager.seaPortConf[_loc2_].@portName;
      }
      
      private function clickBtnLook(param1:Event) : void
      {
         var _loc4_:GpButton = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this.btnPanel.numChildren)
         {
            _loc4_ = this.btnPanel.getChildAt(_loc3_) as GpButton;
            if(_loc4_.isCheck)
            {
               _loc2_ = int(_loc4_.name);
            }
            _loc3_++;
         }
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDRES,_loc2_);
         }
      }
   }
}

