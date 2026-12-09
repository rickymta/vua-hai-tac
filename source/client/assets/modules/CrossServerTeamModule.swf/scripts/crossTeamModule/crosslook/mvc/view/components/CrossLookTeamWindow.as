package crossTeamModule.crosslook.mvc.view.components
{
   import crossTeamModule.crosslook.mvc.view.CrossLookTeamMediator;
   import crossTeamModule.utils.GL;
   import crossTeamModule.utils.Texture;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class CrossLookTeamWindow extends PopUpWindow
   {
      
      public static const NAME:String = "crossTeamModule.crosslook.mvc.view.components.CrossLookTeamWindow";
      
      public static const EVENT_DISMISS:String = "eventDismiss";
      
      public static const BTN_FORMATION:String = "btnFormation";
      
      public static const BTN_READY:String = "btnReady";
      
      public static const BTN_CANCEL_READY:String = "btnCancelReady";
      
      public static const BTN_CHANGE_HERO:String = "btnChange";
      
      public static const BTN_ENTER:String = "btnEnter";
      
      public static const EVENT_LOOK_HANDLER:String = "EVENT_LOOK_HANDLER";
      
      private var _facade:AppFacade;
      
      public var firstOpen:Boolean = true;
      
      public var closeTip:String;
      
      private var _deployBox:UISprite;
      
      private var _readyHeroComp:Vector.<ReadyHeroComp>;
      
      private var _formationComp:FormationComp;
      
      private var _btnFormation:Button;
      
      private var _btnChange:Button;
      
      public var _btnEnter:ImgButton;
      
      private var _btnReady:Button;
      
      private var _btnCancelReady:Button;
      
      private var _inFormation:UISkin;
      
      private var _inFormationLabel:Label;
      
      public function CrossLookTeamWindow()
      {
         super(490,450);
         isLive = false;
         this._setup();
         AppFacade.instance.registerMediator(new CrossLookTeamMediator(this));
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
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_FORMATION).bitmapData);
         this._deployBox = addChild(new UISprite()) as UISprite;
         this._deployBox.x = 20;
         this._deployBox.y = 46;
         var _loc2_:UISkin = this._deployBox.addChild(UIManager.getUISkin(Texture.PANE_BG)) as UISkin;
         _loc2_.setSize(454,378);
         var _loc3_:Label = this._deployBox.addChild(new Label(GL.HERO_FORMATION,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc3_.x = 25;
         _loc3_.y = 2;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = 400;
         _loc3_.height = 18;
         this._formationComp = this._deployBox.addChild(new FormationComp()) as FormationComp;
         this._formationComp.x = 179;
         this._formationComp.y = 26;
         var _loc4_:Label = this._deployBox.addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
         _loc4_.x = 179;
         _loc4_.y = 273;
         _loc4_.width = 263;
         _loc4_.wordWrap = true;
         _loc4_.htmlText = Globalization.getString("crossServerTeam.8");
         this._btnEnter = addChild(new ImgButton(UIManager.getMultiUISkin("crossLookBtn"))) as ImgButton;
         this._btnEnter.x = 265;
         this._btnEnter.y = 355;
         this._btnEnter.addEventListener(MouseEvent.CLICK,this.lookHandler);
      }
      
      private function lookHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(EVENT_LOOK_HANDLER));
      }
      
      public function initReadyHero(param1:Array) : void
      {
         var _loc2_:int = int(param1.length);
         this._readyHeroComp = new Vector.<ReadyHeroComp>(_loc2_,true);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._readyHeroComp[_loc3_] = this._deployBox.addChild(new ReadyHeroComp(param1[_loc3_])) as ReadyHeroComp;
            this._readyHeroComp[_loc3_].x = 12;
            this._readyHeroComp[_loc3_].y = 27 + (this._readyHeroComp[_loc3_].height + 4) * _loc3_;
            _loc3_++;
         }
      }
      
      public function updateReadyHero(param1:Array, param2:Object) : void
      {
         var _loc3_:* = int(param1.length - 1);
         while(_loc3_ > -1)
         {
            this._readyHeroComp[_loc3_].updateReadyHero(param1[_loc3_],false,param2,false,false);
            _loc3_--;
         }
      }
      
      override public function close() : void
      {
         this._superClose();
      }
      
      private function _superClose() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(CrossLookTeamMediator.NAME);
         super.dispose();
      }
      
      public function get readyHeroComp() : Vector.<ReadyHeroComp>
      {
         return this._readyHeroComp;
      }
      
      public function get formationComp() : FormationComp
      {
         return this._formationComp;
      }
      
      public function get btnEnter() : ImgButton
      {
         return this._btnEnter;
      }
   }
}

