package mmo.ui.control.input
{
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class TextInput extends InputModel
   {
      
      private var skin:UISkin = UIManager.getUISkin("pane_normal");
      
      public function TextInput(param1:String, param2:int, param3:TextFormat = null, param4:int = 20)
      {
         addChild(this.skin);
         this.label = new Label(param1,param3 || TextFormatLib.white_12px,[],false);
         this.label.selectable = true;
         this.label.type = TextFieldType.INPUT;
         addChild(this.label);
         this.label.x = 1;
         this.label.y = 1;
         this.label.height = param4;
         this.label.width = param2;
         this.skin.height = param4;
         this.skin.width = param2;
         super();
      }
      
      public function set restrict(param1:String) : void
      {
         this.label.restrict = param1;
      }
      
      public function set text(param1:String) : void
      {
         this.label.text = param1;
      }
      
      public function get text() : String
      {
         return this.label.text;
      }
      
      public function set textFormat(param1:TextFormat) : void
      {
         this.label.defaultTextFormat = param1;
         this.label.text = this.label.text;
      }
      
      public function set skinVisible(param1:Boolean) : void
      {
         this.skin.visible = param1;
      }
      
      public function set isPassword(param1:Boolean) : void
      {
         this.label.displayAsPassword = param1;
      }
      
      public function setCenter() : void
      {
         label.autoSize = "center";
      }
      
      public function setAutoSizeStr(param1:String) : void
      {
         label.autoSize = param1;
      }
   }
}

