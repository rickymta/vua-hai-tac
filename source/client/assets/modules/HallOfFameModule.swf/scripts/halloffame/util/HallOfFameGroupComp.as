package halloffame.util
{
   import flash.display.Sprite;
   import game.events.PageNavigatorEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HallOfFameGroupComp extends UISprite
   {
      
      public static var EVENT_CHANGE_FASHION:String = "EVENT_CHANGE_FASHION";
      
      private var _fashionContentSp:Sprite;
      
      public var nameText:Label;
      
      private var _horPage:PageNavigatorEnhance;
      
      private var MAX_PAGE_NUM:int = 4;
      
      private var _fashionID:int;
      
      private var curHtid:int;
      
      private var fashionIdArr:Array = [];
      
      private var curFashionArr:Array = [];
      
      private var curModel:Object;
      
      private var lookLb:Label;
      
      private var showFashionId:int;
      
      public function HallOfFameGroupComp()
      {
         super();
         this._fashionContentSp = new Sprite();
         addChild(this._fashionContentSp);
         this._fashionContentSp.x = 20;
         this._fashionContentSp.y = 0;
         this.lookLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.lookLb.x = 322;
         this.lookLb.y = 238;
         addChild(this.lookLb);
      }
      
      public function setData(param1:Array, param2:int, param3:int) : void
      {
         var _loc8_:HallOfFameOne = null;
         var _loc9_:int = 0;
         this.fashionIdArr = param1;
         var _loc4_:int = int(this.fashionIdArr.length);
         while(this._fashionContentSp.numChildren > 0)
         {
            this._fashionContentSp.removeChildAt(0);
         }
         var _loc5_:int = 0;
         _loc4_ = int(this.fashionIdArr.length);
         if(!this._horPage)
         {
            this._horPage = new PageNavigatorEnhance();
            this._horPage.x = 290;
            this._horPage.y = 238;
            this._horPage.endPage_btn.x += 40;
            this._horPage.nextPage_btn.x += 40;
            this._horPage.page_txt.visible = false;
            this._horPage.page_bg.visible = false;
            this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         }
         this._horPage.totalPage = param3;
         if(this._horPage)
         {
            this._horPage.visible = true;
         }
         var _loc6_:int = int(this._horPage.currentPage);
         var _loc7_:int = int(this._horPage.totalPage);
         _loc5_ = 0;
         if(_loc4_ > 4)
         {
            _loc4_ = 4;
         }
         while(_loc5_ < _loc4_)
         {
            _loc8_ = new HallOfFameOne();
            _loc9_ = int(param1[_loc5_]);
            _loc8_.setData(this.fashionIdArr[_loc5_]);
            _loc8_.x = int(_loc5_ % this.MAX_PAGE_NUM) * 175;
            _loc8_.y = -185;
            this._fashionContentSp.addChild(_loc8_);
            _loc5_++;
         }
         if(this._horPage != null)
         {
            this.addChildAt(this._horPage,0);
         }
         this.lookLb.text = StringUtil.substitute(Globalization.getString("peakKingFight.7"),_loc6_,_loc7_);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_TOGET_HALLOFFAMEINFO,{
            "typeId":1,
            "pageNum":this._horPage.currentPage
         });
      }
   }
}

