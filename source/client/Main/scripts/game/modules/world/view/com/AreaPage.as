package game.modules.world.view.com
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class AreaPage extends UISprite
   {
      
      public static const event_pageChange:String = "AreaPage_event_pageChange";
      
      private var preButton:Button;
      
      private var nextButton:Button;
      
      private var goToPageButton:Button;
      
      private var _curPage:int;
      
      private var _maxPage:int;
      
      private var txtPage:TextInput;
      
      private var lblname:Label;
      
      public function AreaPage()
      {
         super();
         this.init();
      }
      
      public function set titleName(param1:String) : void
      {
         this.lblname.text = param1;
         this.lblname.x = this.txtPage.x - this.lblname.width - 3;
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         addChild(_loc1_);
         _loc1_.width = 270;
         _loc1_.height = 27;
         this.lblname = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblname);
         this.lblname.y = 4;
         this.preButton = new Button(Globalization.shangyiquyu,TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("button_big"));
         addChild(this.preButton);
         this.preButton.y = 35;
         this.preButton.x = 45;
         this.nextButton = new Button(Globalization.xiayiquyu,TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("button_big"));
         addChild(this.nextButton);
         this.nextButton.y = this.preButton.y;
         this.nextButton.x = this.preButton.x + 90;
         this.goToPageButton = new Button(Globalization.zhuandaoquyu,TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this.goToPageButton);
         this.goToPageButton.setTextOffset(0,-2);
         this.goToPageButton.x = 180;
         this.goToPageButton.y = 2;
         this.txtPage = new TextInput("",60);
         this.txtPage.restrict = "0-9";
         this.txtPage.textFormat = TextFormatLib.format_verdana_0xFFF5CE_12px;
         addChild(this.txtPage);
         this.txtPage.y = 3;
         this.txtPage.x = 105;
         this.preButton.addEventListener(MouseEvent.CLICK,this.clickPageBtn);
         this.nextButton.addEventListener(MouseEvent.CLICK,this.clickPageBtn);
         this.goToPageButton.addEventListener(MouseEvent.CLICK,this.clickPageBtn);
      }
      
      private function clickPageBtn(param1:Event) : void
      {
         switch(param1.currentTarget)
         {
            case this.nextButton:
               ++this._curPage;
               break;
            case this.preButton:
               --this._curPage;
               break;
            case this.goToPageButton:
               this._curPage = int(this.txtPage.text);
         }
         this.validate();
         this.dispatchEvent(new Event(event_pageChange));
      }
      
      public function initPage(param1:int, param2:int) : void
      {
         this._curPage = param1;
         this._maxPage = param2;
         this.validate();
      }
      
      public function get curPage() : int
      {
         return this._curPage;
      }
      
      public function get curPageIndex() : int
      {
         return this._curPage - 1;
      }
      
      public function get maxPage() : int
      {
         return this._maxPage;
      }
      
      private function validate() : void
      {
         if(this._curPage > this._maxPage)
         {
            this._curPage = this._maxPage;
         }
         if(this._curPage < 1)
         {
            this._curPage = 1;
         }
         this.preButton.enabled = this._curPage != 1;
         this.nextButton.enabled = this._curPage < this._maxPage;
         this.txtPage.text = this._curPage.toString();
      }
   }
}

