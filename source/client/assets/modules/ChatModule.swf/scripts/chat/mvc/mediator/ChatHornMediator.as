package chat.mvc.mediator
{
   import chat.event.SendMessageEvent;
   import chat.mvc.view.HornInputPannel;
   import chat.mvc.view.HornOutputPannel;
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ChatHornMediator extends Mediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.ChatHornMediator";
      
      private var _input:HornInputPannel;
      
      private var _output:HornOutputPannel;
      
      private var _msg:MessageReceive;
      
      public var changeValue:Boolean = true;
      
      public function ChatHornMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CHAT_HORN_BOARDCAST,NoticeConst.HORN_SEND_SUCCESS,NoticeConst.ENTER_CARD_HORN,NoticeConst.EXIT_CARD_HORN,NoticeConst.CS_PIRATE_ARENA_STATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CHAT_HORN_BOARDCAST:
               if(GameScene.getCurrentScene() == GameScene.PIRATE_ARENA_BATTLE)
               {
                  return;
               }
               this._msg = param1.getBody() as MessageReceive;
               if(this.changeValue)
               {
                  if(Boolean(this._output) && Boolean(this._output.parent))
                  {
                     this._output.addMessage(this._msg);
                  }
                  else
                  {
                     this.showOutput();
                  }
               }
               else
               {
                  if(this._msg.channel == "speaker")
                  {
                     return;
                  }
                  if(Boolean(this._output) && Boolean(this._output.parent))
                  {
                     this._output.addMessage(this._msg);
                  }
                  else
                  {
                     this.showOutput();
                  }
               }
               break;
            case NoticeConst.HORN_SEND_SUCCESS:
               if(this._input)
               {
                  this._input.setSendStatu();
               }
               break;
            case NoticeConst.ENTER_CARD_HORN:
               this.changeValue = false;
               if(this._output)
               {
                  this._output.close();
               }
               break;
            case NoticeConst.EXIT_CARD_HORN:
               this.changeValue = true;
               if(this._input)
               {
                  this._input.close();
               }
               if(this._output)
               {
                  this._output.close();
               }
               break;
            case NoticeConst.CS_PIRATE_ARENA_STATE:
               if(param1.getBody())
               {
                  if(this._output)
                  {
                     this._output.visible = false;
                  }
               }
               else if(this._output)
               {
                  this._output.visible = true;
               }
         }
      }
      
      public function registerInput(param1:HornInputPannel) : void
      {
         this._input = param1;
         this._input.addEventListener(SendMessageEvent.SENDMSG,this.inputHandler);
         this._input.addEventListener(HornInputPannel.CLOSE_INPUT,this.closeInputHandler);
      }
      
      public function registerOutput(param1:HornOutputPannel) : void
      {
         this._output = param1;
         this._output.initFaceBox();
         this._output.addEventListener(HornOutputPannel.CLOSE,this.outputHandler);
         if(this._msg)
         {
            this._output.addMessage(this._msg);
         }
         this._msg = null;
      }
      
      private function showOutput() : void
      {
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.module_BoardHornOutput);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
      
      private function inputHandler(param1:SendMessageEvent) : void
      {
         var _loc2_:int = 0;
         if(this._input.judgeSever)
         {
            sendNotification(NoticeConst.CS_HORN_SENDMSG,param1.sendMsg);
         }
         else
         {
            _loc2_ = this._input.needGold;
            sendNotification(NoticeConst.CS_CARD_HORN,{
               "msg":param1.sendMsg,
               "needGold":_loc2_
            });
         }
      }
      
      private function closeInputHandler(param1:Event) : void
      {
         if(this._input)
         {
            this._input.removeEventListener(SendMessageEvent.SENDMSG,this.inputHandler);
            this._input.removeEventListener(HornInputPannel.CLOSE_INPUT,this.closeInputHandler);
            this._input = null;
         }
      }
      
      private function outputHandler(param1:Event) : void
      {
         switch(param1.type)
         {
            case HornOutputPannel.CLOSE:
               this._output.removeEventListener(HornOutputPannel.CLOSE,this.outputHandler);
               sendNotification(NoticeConst.DISPOSE_MODULE,ModuleName.module_BoardHornOutput);
               if(Boolean(this._output) && Boolean(this._output.parent))
               {
                  this._output.parent.removeChild(this._output);
                  this._output.dispose();
               }
               this._output = null;
               this.isHorn = false;
         }
      }
      
      public function set isHorn(param1:Boolean) : void
      {
         sendNotification(NoticeConst.HORN_ON_OFF,param1);
      }
      
      public function get isHorn() : Boolean
      {
         if(this._output)
         {
            return true;
         }
         return false;
      }
   }
}

