package
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public class CopyBtn extends MovieClip
   {
      
      public var name_txt:TextField;
      
      public var guide_mc:MovieClip;
      
      private var _selected:Boolean;
      
      public function CopyBtn()
      {
         super();
         stop();
         buttonMode = true;
         mouseChildren = false;
         this.guide_mc.mc.guide_txt.text = getDefinitionByName("util.Globalization").getString("copy.80");
         this.hideGuide();
         addEventListener(MouseEvent.MOUSE_OVER,this.overHandler);
         addEventListener(MouseEvent.MOUSE_OUT,this.outHandler);
         this.name_txt.defaultTextFormat = new TextFormat("verdana",12,16772489);
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         if(!this._selected)
         {
            gotoAndStop(1);
         }
      }
      
      public function setNameAndLevel(param1:String, param2:String) : void
      {
         this.name_txt.text = param1 + " Lv" + param2;
      }
      
      private function overHandler(param1:MouseEvent) : void
      {
         if(!this._selected)
         {
            gotoAndStop(2);
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(this._selected != param1)
         {
            this._selected = param1;
            gotoAndStop(this._selected ? 3 : 1);
         }
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function showGuide() : void
      {
         this.guide_mc.visible = true;
         this.guide_mc.play();
      }
      
      public function hideGuide() : void
      {
         this.guide_mc.visible = false;
         this.guide_mc.stop();
      }
   }
}

