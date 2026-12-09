package game.manager
{
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import game.modules.PackPassWordLock.view.PackPassWordLockC;
   import game.modules.PackPassWordLock.view.PackPassWordLockD;
   import game.modules.PackPassWordLock.view.PackPassWordLockE;
   import game.modules.PackPassWordLock.view.PackPassWordLockF;
   import game.modules.PackPassWordLock.view.PackPassWordLockG;
   import game.modules.town.FPSInfoPanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.FPS;
   
   public class KeyboardManager
   {
      
      private static var _instance:KeyboardManager;
      
      private var stage:Stage;
      
      private var keydic:Object;
      
      private var _lockState:Boolean;
      
      private var fps:FPS;
      
      public function KeyboardManager()
      {
         super();
         this.keydic = {};
      }
      
      public static function get instance() : KeyboardManager
      {
         return _instance = _instance || new KeyboardManager();
      }
      
      public function init(param1:Stage) : void
      {
         this.stage = param1;
         this.stage.tabChildren = false;
         this.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownEvent);
         this.stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUpEvent);
         this.stage.addEventListener(Event.DEACTIVATE,this.stageDeactivate);
      }
      
      private function stageDeactivate(param1:Event) : void
      {
         this.keydic = {};
      }
      
      public function clearFocus() : void
      {
         this.stage.focus = null;
      }
      
      private function keyUpEvent(param1:KeyboardEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:SocketDataEvent = null;
         var _loc4_:FPSInfoPanel = null;
         var _loc5_:int = 0;
         delete this.keydic[param1.keyCode];
         if(this.lockState)
         {
            return;
         }
         switch(param1.keyCode)
         {
            case Keyboard.NUMBER_1:
            case Keyboard.NUMPAD_1:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.NUMBER_1);
               break;
            case Keyboard.NUMBER_2:
            case Keyboard.NUMPAD_2:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.NUMBER_2);
               break;
            case Keyboard.NUMBER_3:
            case Keyboard.NUMPAD_3:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.NUMBER_3);
               break;
            case Keyboard.NUMBER_4:
            case Keyboard.NUMPAD_4:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.NUMBER_4);
               break;
            case Keyboard.NUMBER_5:
            case Keyboard.NUMPAD_5:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.NUMBER_5);
               break;
            case Keyboard.Q:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.Q);
               break;
            case Keyboard.W:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.W);
               break;
            case Keyboard.E:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.E);
               break;
            case Keyboard.R:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.R);
               break;
            case Keyboard.T:
               AppFacade.instance.sendNotification(NoticeConst.KEYBOARD,Keyboard.T);
               break;
            case Keyboard.SPACE:
               if(!PopUpCenter.containsWin(PackPassWordLockC.NAME) && !PopUpCenter.containsWin(PackPassWordLockD.NAME) && !PopUpCenter.containsWin(PackPassWordLockE.NAME) && !PopUpCenter.containsWin(PackPassWordLockF.NAME) && !PopUpCenter.containsWin(PackPassWordLockG.NAME))
               {
                  AppFacade.instance.sendNotification(NoticeConst.TRY_NPC_TALK);
               }
               break;
            case 27:
               PopUpCenter.closeActiveWin();
               break;
            case 192:
               if(this.isKeyDown(Keyboard.X))
               {
                  if(!FPSInfoPanel.curPanel)
                  {
                     _loc4_ = new FPSInfoPanel();
                     this.stage.addChild(_loc4_);
                  }
               }
               break;
            case Keyboard.B:
               _loc5_ = 0;
               while(_loc5_ < 8)
               {
                  _loc3_ = new SocketDataEvent(NetConst.RE_GUILDWAR_SENDGUILDWARRESULT);
                  _loc3_.data = {
                     "win_guild_id":_loc5_ * 2 + 1,
                     "win_guild_server_id":"server_" + _loc5_ * 2,
                     "final_rank":8
                  };
                  BabelTimeSocket.getInstance().dispatchEvent(_loc3_);
                  _loc5_++;
               }
         }
         if(_loc2_)
         {
            if(PopUpCenter.containsWin(_loc2_.moduleName))
            {
               this.stage.focus = null;
               _loc2_.action = ModuleParams.act_Close;
            }
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
         PopUpCenter.handlerKeyboard(param1.keyCode);
      }
      
      private function keyDownEvent(param1:KeyboardEvent) : void
      {
         this.keydic[param1.keyCode] = true;
      }
      
      public function set lockState(param1:Boolean) : void
      {
         this._lockState = param1;
         if(param1)
         {
            this.stageDeactivate(null);
         }
         AppFacade.instance.sendNotification(NoticeConst.KEYBOARD_LOCKCHANGE);
      }
      
      public function get lockState() : Boolean
      {
         return this._lockState;
      }
      
      public function isKeyDown(param1:int) : Boolean
      {
         return this.keydic[param1];
      }
   }
}

