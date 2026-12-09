package challenge.mvc.view
{
   import challenge.mvc.mediator.ChallengeMediator;
   import challenge.mvc.mediator.ScenceUIMediator;
   import challenge.mvc.mediator.SignUIMediator;
   import challenge.mvc.utils.VectorUtilities;
   import challenge.mvc.view.utils.TextureName;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class ChallengeScence extends UISprite implements IModulePart
   {
      
      public static const SIGN:int = 0;
      
      public static const BATTLE:int = 1;
      
      public static const OPEN_MOUDLE:String = "openModule";
      
      public static const BACK_SCENCE:String = "BACK_SCENCE";
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      private var challSign:SignUI;
      
      public var challBattle:ChallengeBattleUI;
      
      private var challenge_bottom:ScenceUI;
      
      public var btnThree:Sprite;
      
      public var sp:UISprite;
      
      public function ChallengeScence()
      {
         super();
         isLive = true;
         this.sp = new UISprite();
         addChild(this.sp);
         this.sp.addChild(UIManager.getUISkin(TextureName.ARENA_BG)) as UISkin;
         this.btnThree = addChild(new Sprite()) as Sprite;
         var _loc1_:Vector.<ImgButton> = new Vector.<ImgButton>(3,true);
         var _loc2_:Vector.<String> = VectorUtilities.getFixedString([TextureName.BTN_FORMATION,TextureName.BTN_PARTNER,TextureName.BTN_BACK]);
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            _loc1_[_loc3_] = this.btnThree.addChild(new ImgButton(UIManager.getMultiUISkin(_loc2_[_loc3_]))) as ImgButton;
            if(_loc3_)
            {
               _loc1_[_loc3_].x = _loc1_[_loc3_ - 1].x + _loc1_[_loc3_ - 1].width + 18;
            }
            else
            {
               _loc1_[_loc3_].x = 33;
            }
            _loc1_[_loc3_].y = 0 - _loc1_[_loc3_].height;
            _loc1_[_loc3_].name = _loc2_[_loc3_];
            _loc3_++;
         }
         this.challBattle = new ChallengeBattleUI();
         this.challBattle.x = 328;
         this.challBattle.y = 35;
         this.challenge_bottom = new ScenceUI();
         AppFacade.instance.registerMediator(new ScenceUIMediator(this.challenge_bottom));
         this.sp.addChild(this.challenge_bottom);
         this.challSign = new SignUI();
         AppFacade.instance.registerMediator(new SignUIMediator(this.challSign));
         AppFacade.instance.registerMediator(new ChallengeMediator(this));
         addEventListener(Event.ADDED_TO_STAGE,this.addtoStageHandler);
      }
      
      private function addtoStageHandler(param1:Event) : void
      {
         this.btnThree.y = Core.stgH - 258;
         this.sp.addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removeHandler);
      }
      
      private function removeHandler(param1:Event) : void
      {
         if(Boolean(stage) && Boolean(stage.hasEventListener(MouseEvent.MOUSE_UP)))
         {
            stage.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         }
         this.sp && this.sp.stopDrag();
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         var _loc2_:Number = this.sp.width - stage.stageWidth;
         var _loc3_:Number = 660 - stage.stageHeight;
         if(_loc2_ == 0 && _loc3_ == 0)
         {
            return;
         }
         this.sp.startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         stage && stage.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         this.sp.stopDrag();
      }
      
      public function setState(param1:int) : void
      {
         switch(param1)
         {
            case 1:
               this.challBattle.parent || this.sp.addChild(this.challBattle);
               this.challSign.parent && this.sp.removeChild(this.challSign);
               break;
            case 0:
               this.challSign.parent || this.sp.addChild(this.challSign);
               this.challBattle.parent && this.sp.removeChild(this.challBattle);
               break;
            default:
               throw new Error(param1 + "该状态不存在");
         }
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ChallengeMediator.NAME);
         AppFacade.instance.removeMediator(ScenceUIMediator.NAME);
         AppFacade.instance.removeMediator(SignUIMediator.NAME);
         this.challBattle && this.challBattle.dispose();
         this.challBattle = null;
         this.challSign && this.challSign.dispose();
         this.challSign = null;
         this.challenge_bottom && this.challenge_bottom.dispose();
         this.challenge_bottom = null;
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
   }
}

