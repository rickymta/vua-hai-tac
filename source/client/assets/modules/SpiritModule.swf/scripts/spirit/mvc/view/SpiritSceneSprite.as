package spirit.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.data.spirit.SpiritData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import spirit.mvc.mediator.SpiritSceneMediator;
   import spirit.mvc.view.scene.SceneLeftPane;
   import spirit.mvc.view.scene.SpiritFieldListPane;
   import spirit.mvc.view.scene.SpiritMoveScience;
   
   public class SpiritSceneSprite extends UISprite implements IModulePart
   {
      
      public static const UNFREEZE:String = "unfreeze";
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var canMoveSp:UISprite;
      
      public var treasureBox:MovieClip;
      
      public var spiritMoveScience:SpiritMoveScience;
      
      public var topMenu:UISprite;
      
      public var btn_spiritHeritage:ImgButton;
      
      public var btn_spiritCave:ImgButton;
      
      public var btn_guideBook:ImgButton;
      
      public var btn_partner:ImgButton;
      
      public var btn_bag:ImgButton;
      
      public var btn_back:ImgButton;
      
      public var leftState:SceneLeftPane;
      
      public var bottomPane:SpiritFieldListPane;
      
      private var selectSpiritUid:String;
      
      public var spiritDataList:Dictionary;
      
      public function SpiritSceneSprite()
      {
         super();
         isLive = false;
         this.canMoveSp = new UISprite();
         addChild(this.canMoveSp);
         var _loc1_:UISkin = UIManager.getUISkin("spiritModule_bg");
         this.canMoveSp.addChild(_loc1_);
         this.treasureBox = AssetManager.getMc("CrystalBox");
         this.treasureBox.stop();
         this.treasureBox.buttonMode = true;
         this.treasureBox.x = 636;
         this.treasureBox.y = 294;
         this.canMoveSp.addChild(this.treasureBox);
         var _loc2_:MovieClip = AssetManager.getMc("SpiritForestEffect");
         _loc2_.x = 660;
         _loc2_.y = 330;
         _loc2_.mouseEnabled = false;
         _loc2_.play();
         this.canMoveSp.addChild(_loc2_);
         this.spiritMoveScience = new SpiritMoveScience();
         this.spiritMoveScience.x = 30;
         this.spiritMoveScience.y = 50;
         this.canMoveSp.addChild(this.spiritMoveScience);
         var _loc3_:UISkin = UIManager.getUISkin("spiritForest_tilte");
         _loc3_.x = 557;
         addChild(_loc3_);
         this.spiritDataList = new Dictionary();
         this.initTopMenu();
         this.leftState = new SceneLeftPane();
         this.leftState.y = 156;
         addChild(this.leftState);
         this.bottomPane = new SpiritFieldListPane();
         this.bottomPane.x = (Core.stgW - this.bottomPane.width) * 0.5;
         this.bottomPane.y = Core.stgH - this.bottomPane.PANE_DEF_HEIGHT;
         addChild(this.bottomPane);
         this.canMoveSp.addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removeHandler);
         AppFacade.instance.registerMediator(new SpiritSceneMediator(this));
      }
      
      private function removeHandler(param1:Event) : void
      {
         if(Boolean(stage) && Boolean(stage.hasEventListener(MouseEvent.MOUSE_UP)))
         {
            stage.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         }
         this.canMoveSp && this.canMoveSp.stopDrag();
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         var _loc2_:Number = this.canMoveSp.width - stage.stageWidth;
         var _loc3_:Number = 660 - stage.stageHeight;
         if(_loc2_ == 0 && _loc3_ == 0)
         {
            return;
         }
         this.canMoveSp.startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         stage && stage.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         this.canMoveSp.stopDrag();
      }
      
      private function initTopMenu() : void
      {
         this.topMenu = new UISprite();
         this.topMenu.x = Core.stgW - 284;
         this.topMenu.y = 0;
         addChild(this.topMenu);
         this.btn_spiritHeritage = new ImgButton(UIManager.getMultiUISkin("btn_spiritHeritage"));
         this.btn_spiritHeritage.y = 73 - this.btn_spiritHeritage.height;
         this.btn_spiritHeritage.x = -160;
         this.topMenu.addChild(this.btn_spiritHeritage);
         this.btn_spiritCave = new ImgButton(UIManager.getMultiUISkin("btn_spiritCave"));
         this.btn_spiritCave.y = 73 - this.btn_spiritCave.height;
         this.btn_spiritCave.x = -74;
         this.topMenu.addChild(this.btn_spiritCave);
         this.btn_guideBook = new ImgButton(UIManager.getMultiUISkin("btn_guideBook"));
         this.btn_guideBook.y = 73 - this.btn_guideBook.height;
         this.btn_guideBook.x = 2;
         this.topMenu.addChild(this.btn_guideBook);
         this.btn_partner = new ImgButton(UIManager.getMultiUISkin("partner2"));
         this.btn_partner.x = 76;
         this.btn_partner.y = 68 - this.btn_partner.height;
         this.topMenu.addChild(this.btn_partner);
         this.btn_bag = new ImgButton(UIManager.getMultiUISkin("bag2"));
         this.btn_bag.x = 147;
         this.btn_bag.y = 68 - this.btn_bag.height;
         this.topMenu.addChild(this.btn_bag);
         this.btn_back = new ImgButton(UIManager.getMultiUISkin("btn_back"));
         this.btn_back.x = 215;
         this.btn_back.y = 68 - this.btn_back.height;
         this.topMenu.addChild(this.btn_back);
      }
      
      public function updateForest(param1:Dictionary, param2:String) : void
      {
         this.spiritDataList = param1;
         this.spiritMoveScience.setData(param1,param2);
      }
      
      public function updateSpiritInfo(param1:SpiritData, param2:String) : void
      {
         if(!this.spiritDataList[param1.uid])
         {
            return;
         }
         this.spiritDataList[param1.uid] = param1;
         this.spiritMoveScience.updateSpiritInfo(param1,param2);
      }
      
      public function delSpirit(param1:String) : Boolean
      {
         if(!this.spiritDataList[param1])
         {
            return false;
         }
         if(this.selectSpiritUid == param1)
         {
            this.selectSpiritUid = null;
         }
         delete this.spiritDataList[param1];
         this.spiritMoveScience.delSpirit(param1);
         return true;
      }
      
      public function addSpirit(param1:SpiritData, param2:String) : void
      {
         this.spiritDataList[param1.uid] = param1;
         this.spiritMoveScience.addSpirit(param1,param2);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_ALL_HERO_PROPERTY);
         super.dispose();
         AppFacade.instance.removeMediator(SpiritSceneMediator.NAME);
      }
   }
}

