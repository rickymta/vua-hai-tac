package mmo.ui.control.page
{
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class PageNavigatorEnhance extends PageNavigator
   {
      
      public var firstPage_btn:Button;
      
      public var endPage_btn:Button;
      
      public function PageNavigatorEnhance(param1:Vector.<UISkin> = null, param2:Vector.<UISkin> = null)
      {
         this.firstPage_btn = new Button("",null,24,param1 ? param1 : UIManager.getMultiUISkin("endpage"));
         this.firstPage_btn.name = "firstPage_btn";
         this.firstPage_btn.x = -3;
         this.firstPage_btn.y = 0;
         this.firstPage_btn.scaleX = -1;
         addChild(this.firstPage_btn);
         this.endPage_btn = new Button("",null,24,param1 ? param1 : UIManager.getMultiUISkin("endpage"));
         this.endPage_btn.name = "endPage_btn";
         this.endPage_btn.x = 105;
         this.endPage_btn.y = 0;
         addChild(this.endPage_btn);
         super(param1,param2);
         this.firstPage_btn.addEventListener(MouseEvent.CLICK,this.changePage);
         this.endPage_btn.addEventListener(MouseEvent.CLICK,this.changePage);
      }
      
      override protected function changePage(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "firstPage_btn":
               currentPage = 1;
               break;
            case "prePage_btn":
               currentPage = currentPage - 1;
               break;
            case "nextPage_btn":
               currentPage += 1;
               break;
            case "endPage_btn":
               currentPage = totalPage;
               break;
            default:
               throw new Error("不认识的按钮被点击了");
         }
         dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,currentPage));
      }
      
      override protected function freshUI() : void
      {
         if(totalPage == 0)
         {
            this.firstPage_btn.enabled = false;
            prePage_btn.enabled = false;
            nextPage_btn.enabled = false;
            this.endPage_btn.enabled = false;
            this.firstPage_btn.filters = prePage_btn.filters = nextPage_btn.filters = this.endPage_btn.filters = [FilterLib.enbaleFilter];
            prePage_btn.filters = nextPage_btn.filters = [FilterLib.enbaleFilter];
            page_txt.text = String(currentPage) + " / " + String(totalPage);
            return;
         }
         this.firstPage_btn.enabled = true;
         prePage_btn.enabled = true;
         nextPage_btn.enabled = true;
         this.endPage_btn.enabled = true;
         this.firstPage_btn.filters = prePage_btn.filters = nextPage_btn.filters = this.endPage_btn.filters = [];
         prePage_btn.filters = nextPage_btn.filters = [];
         if(currentPage == 1)
         {
            this.firstPage_btn.enabled = false;
            prePage_btn.enabled = false;
            this.firstPage_btn.filters = prePage_btn.filters = [FilterLib.enbaleFilter];
            prePage_btn.filters = [FilterLib.enbaleFilter];
         }
         if(currentPage == totalPage)
         {
            nextPage_btn.enabled = false;
            this.endPage_btn.enabled = false;
            nextPage_btn.filters = this.endPage_btn.filters = [FilterLib.enbaleFilter];
            nextPage_btn.filters = [FilterLib.enbaleFilter];
         }
         page_txt.text = String(currentPage) + " / " + String(totalPage);
      }
   }
}

