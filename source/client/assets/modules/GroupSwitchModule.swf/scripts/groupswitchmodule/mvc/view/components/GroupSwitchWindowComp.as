package groupswitchmodule.mvc.view.components
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import groupswitchmodule.mvc.controller.DataCommonReadyCommand;
   import groupswitchmodule.mvc.controller.StartupCommand;
   import groupswitchmodule.mvc.model.DataProxy;
   import groupswitchmodule.mvc.model.ServiceProxy;
   import groupswitchmodule.mvc.view.GroupSwitchWindowMediator;
   import groupswitchmodule.mvc.view.utils.GL;
   import groupswitchmodule.mvc.view.utils.TextureName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.TextStyle;
   
   public class GroupSwitchWindowComp extends PopUpWindow
   {
      
      public static const BTN_RADIO:String = "groupswitchmodule.mvc.view.components.groupswitchwindowcomp.radiobtn";
      
      public static const BTN_ICON:String = "iconBTN";
      
      public static const BTN_CONFIRM:String = "confirmBTN";
      
      private var _facade:AppFacade;
      
      private var _box:UISprite;
      
      private var _info:Label;
      
      private var _radios:Vector.<RadioButton>;
      
      private var _icons:Vector.<GroupIconComp>;
      
      public function GroupSwitchWindowComp()
      {
         super(420,456);
         isLive = false;
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.GROUP_SWITCH_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.GROUP_SWITCH_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.GROUP_SWITCH_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE).bitmapData,-16);
         this._box = addChild(new UISprite()) as UISprite;
         this._initMVC();
      }
      
      public function setGroupIcon(param1:Vector.<Vector.<String>>, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc5_:* = 0;
         var _loc4_:int = int(param1.length);
         if(this._icons)
         {
            _loc5_ = int(this._icons.length - 1);
            while(_loc5_ > -1)
            {
               this._icons[_loc5_].parent.removeChild(this._icons[_loc5_]);
               this._icons[_loc5_] = null;
               _loc5_--;
            }
         }
         else
         {
            this._icons = new Vector.<GroupIconComp>(2,true);
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc5_ != param2)
            {
               this._icons[_loc3_] = this._box.addChild(new GroupIconComp(param1[_loc5_][2],param1[_loc5_][0])) as GroupIconComp;
               this._icons[_loc3_].name = BTN_ICON + TextStyle.CHAR_UNDERLINE + _loc5_;
               this._icons[_loc3_].x = 65 + _loc3_ * 182;
               this._icons[_loc3_].y = 50;
               _loc3_++;
            }
            _loc5_++;
         }
      }
      
      public function setInfo(param1:String) : void
      {
         var _loc2_:UISkin = null;
         if(this._info == null)
         {
            _loc2_ = this._box.addChild(UIManager.getUISkin(TextureName.TEXT_BG)) as UISkin;
            _loc2_.x = 23;
            _loc2_.y = 158;
            _loc2_.setSize(374,98);
            this._info = this._box.addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
            this._info.x = 27;
            this._info.y = 162;
            this._info.wordWrap = true;
            this._info.width = 368;
            this._info.height = 94;
         }
         this._info.text = param1;
      }
      
      public function initRadioButton(param1:Vector.<String>) : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:int = int(param1.length);
         this._radios = new Vector.<RadioButton>(_loc3_,true);
         var _loc4_:Number = 273;
         if(_loc3_ == 3)
         {
            _loc4_ = 260;
         }
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = this._box.addChild(UIManager.getUISkin(TextureName.RADIO_BG)) as UISkin;
            _loc2_.x = 28;
            _loc2_.y = _loc4_ + 30 * _loc5_;
            _loc2_.setSize(276,28);
            this._radios[_loc5_] = this._box.addChild(new RadioButton(param1[_loc5_],TextFormatLib.format_0xFFB932_12px,BTN_RADIO,false,null,true)) as RadioButton;
            this._radios[_loc5_].name = BTN_RADIO + TextStyle.CHAR_UNDERLINE + _loc5_;
            if(_loc5_ == 0)
            {
               this._radios[_loc5_].isCheck = true;
            }
            this._radios[_loc5_].x = 40;
            this._radios[_loc5_].y = _loc2_.y + 2;
            _loc5_++;
         }
         var _loc6_:Button = this._box.addChild(new Button(Globalization.getString(GL.BTN_CONFIRM),null,64,UIManager.getMultiUISkin(TextureName.BTN))) as Button;
         _loc6_.name = BTN_CONFIRM;
         _loc6_.x = 322;
         _loc6_.y = this._radios[_loc3_ - 1].y;
         var _loc7_:UISkin = this._box.addChildAt(UIManager.getUISkin(TextureName.GROUP_BG),0) as UISkin;
         _loc7_.x = 12;
         _loc7_.y = 36;
         _loc7_.setSize(396,322);
         var _loc8_:UISkin = this._box.addChild(UIManager.getUISkin(TextureName.PANE_LIGHT_BG)) as UISkin;
         _loc8_.x = 12;
         _loc8_.y = 360;
         var _loc9_:Label = this._box.addChild(new Label(Globalization.getString(GL.INFO),TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc9_.x = 19;
         _loc9_.y = _loc8_.y + 7;
         _loc9_.wordWrap = true;
         _loc9_.width = 382;
         _loc9_.height = _loc9_.textHeight + 4;
         _loc8_.setSize(396,_loc9_.height + 18);
      }
      
      public function setRadioButton(param1:int, param2:String) : void
      {
         this._radios[param1].setRadioText(param2);
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.GROUP_SWITCH_STARTUP,NoticeConst.GROUP_SWITCH_DATA_COMMON_READY);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(GroupSwitchWindowMediator.NAME);
      }
      
      override public function show(param1:Object) : void
      {
         this._setup();
         super.show(param1);
      }
      
      override public function close() : void
      {
         this.kill();
         super.close();
      }
      
      public function get icons() : Vector.<GroupIconComp>
      {
         return this._icons;
      }
   }
}

