package teamguildchallenge.view.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import teamguildchallenge.proxy.GuildFightInfo;
   
   public class Line extends UISprite
   {
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "down";
      
      public static const WIN:int = 1;
      
      public static const LOSE:int = 2;
      
      protected var line:UISkin;
      
      protected var _lineW:Number;
      
      protected var _lineH:Number;
      
      protected var _direction:String;
      
      private var _useSkin:Boolean;
      
      protected var pane:Sprite;
      
      public var data:GuildFightInfo;
      
      public var data1:GuildFightInfo;
      
      public var data2:GuildFightInfo;
      
      public function Line(param1:Number, param2:Number, param3:int, param4:String, param5:Boolean = false)
      {
         super();
         this._useSkin = param5;
         this._lineW = param1;
         this._lineH = param2;
         this._direction = param4;
         this.pane = new Sprite();
         addChild(this.pane);
         this.updateState(param3);
      }
      
      public function updateState(param1:int) : void
      {
         var _loc2_:String = "";
         if(this._useSkin)
         {
            _loc2_ = param1 == WIN ? "line_light" : "line_black";
         }
         else
         {
            _loc2_ = param1 == WIN ? "cornerLine_light" : "cornerLine_black";
         }
         this.createLine(_loc2_);
         switch(this._direction)
         {
            case UP:
               this.line.y = 11;
               this.line.scaleY = -1;
               break;
            case DOWN:
               this.line.y = 0;
               this.line.scaleY = 1;
               break;
            default:
               throw new Error(this._direction + "该开口方向不存在");
         }
      }
      
      public function setData(param1:GuildFightInfo) : void
      {
         this.data = param1;
         this.name = String("line_" + param1.server_id + "_" + param1.leaderId);
      }
      
      public function setData2(param1:GuildFightInfo) : void
      {
         if(this.data1 == null)
         {
            this.data1 = param1;
         }
         else
         {
            this.data2 = param1;
         }
         if(this.data1 == null || this.data2 == null)
         {
            return;
         }
         this.name = String("line_" + this.data1.server_id + "_" + this.data1.leaderId + "_" + this.data2.server_id + "_" + this.data2.leaderId);
      }
      
      private function createLine(param1:String) : void
      {
         this.line && this.line.parent && this.pane.removeChild(this.line);
         this.line = UIManager.getUISkin(param1);
         this.line.setSize(this._lineW,this._lineH);
         this.pane.addChildAt(this.line,0);
      }
      
      override public function get height() : Number
      {
         return 11;
      }
      
      public function clearInfo() : void
      {
         this.name = "";
         this.updateState(LOSE);
      }
      
      public function addListener() : void
      {
      }
   }
}

