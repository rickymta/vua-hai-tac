package mmo.ui.control.input
{
   import flash.events.Event;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollBar.ScrollBar_Y;
   import mmo.ui.event.ScrollBarEvent;
   
   public class TextArea extends InputModel
   {
      
      private var scrollBar:ScrollBar_Y;
      
      private var bg:UISkin;
      
      public function TextArea(param1:String, param2:int, param3:int, param4:TextFormat = null, param5:UISkin = null)
      {
         this.bg = param5 ? param5 : UIManager.getUISkin("pane_normal");
         addChild(this.bg);
         this.label = new Label(param1,param4,[],false);
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.selectable = true;
         this.label.type = TextFieldType.INPUT;
         addChild(this.label);
         this.init(param2,param3);
         super();
      }
      
      public function set textBgSkin(param1:UISkin) : void
      {
         var _loc2_:int = this.bg.width;
         var _loc3_:int = this.bg.height;
         this.bg.parent.removeChild(this.bg);
         this.bg.dispose();
         this.bg = param1;
         this.bg.setSize(_loc2_,_loc3_);
         addChildAt(this.bg,0);
      }
      
      public function set text(param1:String) : void
      {
         this.label.text = param1;
      }
      
      public function set htmlText(param1:String) : void
      {
         this.label.htmlText = param1;
      }
      
      public function get text() : String
      {
         return this.label.text;
      }
      
      private function init(param1:int, param2:int) : void
      {
         this.scrollBar = new ScrollBar_Y(param2);
         addChild(this.scrollBar);
         this.scrollBar.x = param1 - this.scrollBar.width;
         this.label.height = param2;
         this.bg.setSize(param1,param2);
         this.scrollBar.setHeight(param2);
         this.scrollBar.resetScrollButtonSizeByScroll(this.label.maxScrollV,this.label.numLines);
         this.scrollBar.enabled = this.label.maxScrollV > 1;
         this.scrollBar.addEventListener(ScrollBarEvent.Progress_Update,this.progressUpdata);
         this.label.addEventListener(Event.SCROLL,this.textScroll);
         this.updateTxtW();
      }
      
      private function updateTxtW() : void
      {
         var _loc1_:int = this.scrollBar.enabled ? int(this.scrollBar.x) : int(this.scrollBar.x + this.scrollBar.width);
         _loc1_ != label.width && (label.width = _loc1_);
      }
      
      private function progressUpdata(param1:Event) : void
      {
         this.label.removeEventListener(Event.SCROLL,this.textScroll);
         this.label.scrollV = this.label.maxScrollV * this.scrollBar.progress;
         this.label.addEventListener(Event.SCROLL,this.textScroll);
      }
      
      override public function dispose() : void
      {
         this.label.removeEventListener(Event.SCROLL,this.textScroll);
         super.dispose();
      }
      
      private function textScroll(param1:Event) : void
      {
         this.scrollBar.enabled = this.label.maxScrollV > 1;
         this.updateTxtW();
         if(!this.scrollBar.enabled)
         {
            return;
         }
         this.scrollBar.resetScrollButtonSizeByScroll(this.label.maxScrollV,this.label.numLines);
         if(this.label.scrollV == this.label.maxScrollV)
         {
            this.scrollBar.setProgress(1,false);
         }
         else
         {
            this.scrollBar.setProgress((this.label.scrollV - 1) / (this.label.maxScrollV - 1),false);
         }
      }
      
      public function set visibleBG(param1:Boolean) : void
      {
         this.bg.visible = param1;
      }
   }
}

