package
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mx.utils.ObjectUtil;
   
   public class Console extends Sprite
   {
      
      private static var _instance:Console;
      
      private static const cmdName:String = "console.execute";
      
      private var _cmdTextFiled:TextField;
      
      private var _resultTextFiled:TextField;
      
      private var _cmdsArr:Vector.<String>;
      
      private var _cmdIndex:int = -1;
      
      public function Console(param1:Singleton)
      {
         super();
         if(!param1)
         {
            throw new Error("Singleton");
         }
         visible = false;
         this._cmdTextFiled = new TextField();
         this._cmdTextFiled.addEventListener(TextEvent.TEXT_INPUT,this.onTextInput);
         this._cmdTextFiled.type = "input";
         var _loc2_:TextFormat = new TextFormat("verdana",14,16777215);
         this._cmdTextFiled.defaultTextFormat = _loc2_;
         this.refreshCMDTF();
         this._cmdTextFiled.backgroundColor = 6710886;
         this._cmdTextFiled.background = true;
         this._resultTextFiled = new TextField();
         this._resultTextFiled.type = "input";
         this._resultTextFiled.defaultTextFormat = _loc2_;
         this._resultTextFiled.text = "控制台开启:";
         this._resultTextFiled.selectable = true;
         this._resultTextFiled.backgroundColor = 6710886;
         this._resultTextFiled.background = true;
         addChild(this._cmdTextFiled);
         addChild(this._resultTextFiled);
         this._cmdsArr = Vector.<String>([]);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         BabelTimeSocket.getInstance().regCallback("consoleCMDReturn",this.consoleCMDReturnHandler);
      }
      
      public static function getInstance() : Console
      {
         return _instance = _instance || new Console(new Singleton());
      }
      
      private function onTextInput(param1:TextEvent) : void
      {
         this._cmdTextFiled.text = this._cmdTextFiled.text.replace(/.*>/g,">");
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         addEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:String = null;
         param1.stopImmediatePropagation();
         if(!visible)
         {
            return;
         }
         switch(param1.keyCode)
         {
            case Keyboard.UP:
               this.showPrevCMD();
               break;
            case Keyboard.DOWN:
               this.showNextCMD();
               break;
            case Keyboard.ENTER:
               _loc2_ = this._cmdTextFiled.text;
               _loc2_ = _loc2_.replace(/> */,"");
               if(_loc2_ != "")
               {
                  this._resultTextFiled.appendText("\n命令:" + _loc2_);
                  this._cmdsArr.push(_loc2_);
                  this.sendCMD(_loc2_);
               }
               this._cmdIndex = this._cmdsArr.length;
               this.refreshCMDTF();
               this._resultTextFiled.scrollV = this._resultTextFiled.maxScrollV;
               break;
            case Keyboard.BACKQUOTE:
               param1.ctrlKey && this.switchConsole();
         }
      }
      
      private function showPrevCMD() : void
      {
         if(this._cmdIndex > 0)
         {
            --this._cmdIndex;
            this.showCMD(this._cmdIndex);
         }
      }
      
      private function showNextCMD() : void
      {
         if(this._cmdIndex < this._cmdsArr.length - 1)
         {
            ++this._cmdIndex;
            this.showCMD(this._cmdIndex);
         }
      }
      
      private function sendCMD(param1:String) : void
      {
         var _loc2_:Array = param1.split("|");
         if(_loc2_.length > 1)
         {
            BabelTimeSocket.getInstance().sendMessage.apply(null,[_loc2_.shift(),new SocketCallback("consoleCMDReturn",[param1])].concat(_loc2_));
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(cmdName,new SocketCallback("consoleCMDReturn",[param1]),param1);
         }
      }
      
      private function consoleCMDReturnHandler(param1:SocketDataEvent) : void
      {
         this._resultTextFiled.appendText("\n结果:" + ObjectUtil.toString(param1.data));
         this._resultTextFiled.scrollV = this._resultTextFiled.maxScrollV;
         this.handleResult(param1.callbackParames);
      }
      
      private function refreshCMDTF() : void
      {
         this._cmdTextFiled.text = ">";
         this._cmdTextFiled.setSelection(1,1);
      }
      
      private function handleResult(param1:Object) : void
      {
         var _loc2_:* = param1[0];
         switch(0)
         {
         }
      }
      
      private function showCMD(param1:int = -1) : void
      {
         this._cmdTextFiled.text = ">" + this._cmdsArr[param1];
      }
      
      public function dispose() : void
      {
         BabelTimeSocket.getInstance().removeCallback("consoleCMDReturn",this.consoleCMDReturnHandler);
         removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         parent && parent.removeChild(this);
      }
      
      public function switchConsole() : void
      {
         visible = !visible;
         if(visible)
         {
            this._cmdTextFiled.width = stage.stageWidth;
            this._cmdTextFiled.height = 50;
            this._cmdTextFiled.y = 150;
            this._resultTextFiled.width = stage.stageWidth;
            this._resultTextFiled.height = 150;
            this.refreshCMDTF();
            stage.focus = this._cmdTextFiled;
         }
         else
         {
            graphics.clear();
         }
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
