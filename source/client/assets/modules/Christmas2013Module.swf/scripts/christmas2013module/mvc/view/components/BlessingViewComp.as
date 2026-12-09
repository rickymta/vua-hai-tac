package christmas2013module.mvc.view.components
{
   import christmas2013module.mvc.view.utils.GL;
   import christmas2013module.mvc.view.utils.Texture;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.text.RichTextArea;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ScrollBarEvent;
   
   public class BlessingViewComp extends PopUpWindow
   {
      
      public static const NAME:String = "christmas2013module.mvc.view.components.BlessingViewComp";
      
      private var chat_output:RichTextArea;
      
      private var scrollBar:ChatScrollBar_Y;
      
      private var _configXML:XML;
      
      private var isMove:Boolean = true;
      
      public function BlessingViewComp(param1:String)
      {
         super(446,266);
         isLive = false;
         title = GL.BLESSING_VIEW;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc2_.x = 6;
         _loc2_.y = 30;
         _loc2_.setSize(434,220);
         this._configXML = new XML(XmlManager.getXml("face").child("face").copy());
         this._configXML = this._configXML.appendChild(XmlManager.getXml("face").mc.children().copy());
         this.chat_output = addChild(new RichTextArea(400,200)) as RichTextArea;
         this.chat_output.configXML = this._configXML;
         this.chat_output.x = 20;
         this.chat_output.y = 40;
         this.chat_output.textField.wordWrap = true;
         this.chat_output.textField.multiline = true;
         this.chat_output.textField.filters = [FilterLib.glow_0x272727];
         this.initScrollBar();
         this.chat_output.appendRichText(param1);
         var _loc3_:int = int(this.chat_output.textField.scrollV);
         if(this.isMove)
         {
            this.chat_output.textField.scrollV = this.chat_output.textField.maxScrollV;
         }
         else
         {
            this.chat_output.textField.scrollV = _loc3_;
         }
      }
      
      override public function get width() : Number
      {
         return 446;
      }
      
      override public function get height() : Number
      {
         return 266;
      }
      
      private function initScrollBar() : void
      {
         this.scrollBar = new ChatScrollBar_Y(this.chat_output.textField.height);
         this.scrollBar.x = this.chat_output.x + this.chat_output.width - 6;
         this.scrollBar.y = this.chat_output.y;
         addChild(this.scrollBar);
         this.scrollBar.enabled = this.chat_output.textField.maxScrollV > 1;
         this.scrollBar.addEventListener(ScrollBarEvent.Progress_Update,this.progressUpdata);
         this.scrollBar.addEventListener("downClick",this.downCkickHandler);
         this.scrollBar.addEventListener("upClick",this.upClickhandler);
         this.chat_output.textField.addEventListener(Event.SCROLL,this.textScroll);
      }
      
      private function progressUpdata(param1:Event) : void
      {
         this.chat_output.textField.removeEventListener(Event.SCROLL,this.textScroll);
         this.chat_output.textField.scrollV = this.chat_output.textField.maxScrollV * this.scrollBar.progress;
         this.isMove = this.scrollBar.progress == 1;
         this.chat_output.textField.addEventListener(Event.SCROLL,this.textScroll);
      }
      
      private function upClickhandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(this.chat_output.textField.scrollV);
         if(_loc2_ > 1)
         {
            this.chat_output.textField.scrollV = _loc2_ - 1;
         }
      }
      
      private function downCkickHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(this.chat_output.textField.scrollV);
         var _loc3_:int = int(this.chat_output.textField.maxScrollV);
         if(_loc2_ < _loc3_)
         {
            this.chat_output.textField.scrollV = _loc2_ + 1;
         }
      }
      
      private function textScroll(param1:Event) : void
      {
         this.scrollBar.enabled = this.chat_output.textField.maxScrollV > 1;
         if(!this.scrollBar.enabled)
         {
            return;
         }
         this.scrollBar.resetScrollButtonSizeByScroll(this.chat_output.textField.maxScrollV,this.chat_output.textField.numLines);
         if(this.isMove)
         {
            this.scrollBar.setProgress(1,false);
            if(this.chat_output.textField.scrollV != this.chat_output.textField.maxScrollV)
            {
               this.chat_output.textField.scrollV = this.chat_output.textField.maxScrollV;
            }
         }
         else
         {
            this.scrollBar.setProgress((this.chat_output.textField.scrollV - 1) / (this.chat_output.textField.maxScrollV - 1),false);
         }
      }
   }
}

