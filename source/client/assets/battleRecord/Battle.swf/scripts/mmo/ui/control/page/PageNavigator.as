package mmo.ui.control.page
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class PageNavigator extends UISprite
   {
      
      public var prePage_btn:Button;
      
      public var nextPage_btn:Button;
      
      public var page_txt:Label;
      
      public var page_bg:UISkin;
      
      private var _currentPage:uint;
      
      private var _totalPage:uint;
      
      public function PageNavigator(param1:Vector.<UISkin> = null, param2:Vector.<UISkin> = null)
      {
         super();
         this._currentPage = 1;
         this._totalPage = 1;
         this.page_bg = UIManager.getUISkin("page_bg");
         this.page_bg.x = 27;
         this.page_bg.y = 2;
         this.page_bg.setSize(48,20);
         addChild(this.page_bg);
         this.page_txt = new Label("1/1",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.page_txt.autoSize = TextFieldAutoSize.CENTER;
         this.page_txt.x = 27;
         this.page_txt.y = 2;
         this.page_txt.width = 48;
         this.page_txt.height = 20;
         addChild(this.page_txt);
         this.prePage_btn = new Button("",null,24,param1 ? param1 : UIManager.getMultiUISkin("button_left"));
         this.prePage_btn.name = "prePage_btn";
         this.prePage_btn.x = 0;
         this.prePage_btn.y = 0;
         addChild(this.prePage_btn);
         this.nextPage_btn = new Button("",null,24,param2 ? param2 : UIManager.getMultiUISkin("button_right"));
         this.nextPage_btn.name = "nextPage_btn";
         this.nextPage_btn.x = 79;
         this.nextPage_btn.y = 0;
         addChild(this.nextPage_btn);
         this.freshUI();
         this.nextPage_btn.addEventListener(MouseEvent.CLICK,this.changePage);
         this.prePage_btn.addEventListener(MouseEvent.CLICK,this.changePage);
      }
      
      public function init(param1:uint, param2:uint) : void
      {
         this._currentPage = param1;
         this._totalPage = param2 ? param2 : 1;
         this.freshUI();
      }
      
      protected function changePage(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "prePage_btn":
               --this.currentPage;
               break;
            case "nextPage_btn":
               this.currentPage += 1;
               break;
            default:
               throw new Error("不认识的按钮被点击了");
         }
         dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this.currentPage));
      }
      
      protected function freshUI() : void
      {
         if(this.totalPage == 0)
         {
            this.prePage_btn.enabled = false;
            this.nextPage_btn.enabled = false;
            this.prePage_btn.filters = this.nextPage_btn.filters = [FilterLib.enbaleFilter];
            this.page_txt.text = String(this.currentPage) + " / " + String(this.totalPage);
            return;
         }
         this.prePage_btn.enabled = true;
         this.nextPage_btn.enabled = true;
         this.prePage_btn.filters = this.nextPage_btn.filters = [];
         if(this.currentPage == 1)
         {
            this.prePage_btn.enabled = false;
            this.prePage_btn.filters = [FilterLib.enbaleFilter];
         }
         if(this.currentPage == this.totalPage)
         {
            this.nextPage_btn.enabled = false;
            this.nextPage_btn.filters = [FilterLib.enbaleFilter];
         }
         this.page_txt.text = String(this.currentPage) + " / " + String(this.totalPage);
      }
      
      public function get currentPage() : uint
      {
         return this._currentPage;
      }
      
      public function set currentPage(param1:uint) : void
      {
         this._currentPage = param1;
         this.freshUI();
      }
      
      public function get totalPage() : uint
      {
         return this._totalPage;
      }
      
      public function set totalPage(param1:uint) : void
      {
         this._totalPage = param1;
         this.freshUI();
      }
   }
}

