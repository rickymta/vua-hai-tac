package fashionRomm.view
{
   import fashionRomm.event.MyEvent;
   import fashionRomm.view.ui.CompositionAltWin;
   import fashionRomm.view.ui.FashionUI;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FashionShowGroup extends UISprite
   {
      
      public static var EVENT_CHANGE_FASHION:String = "EVENT_CHANGE_FASHION";
      
      private var _fashionContentSp:Sprite;
      
      public var nameText:Label;
      
      private var _horPage:PageNavigatorEnhance;
      
      private var MAX_PAGE_NUM:int = 3;
      
      private var _fashionID:int;
      
      private var curHtid:int;
      
      private var fashionIdArr:Array = [];
      
      private var curFashionArr:Array = [];
      
      private var curModel:Object;
      
      private var lookLb:Label;
      
      private var showFashionId:int;
      
      public function FashionShowGroup()
      {
         super();
         this._fashionContentSp = new Sprite();
         addChild(this._fashionContentSp);
         this._fashionContentSp.x = 20;
         this._fashionContentSp.y = 0;
         this.lookLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.lookLb.x = 235;
         this.lookLb.y = 157;
         addChild(this.lookLb);
      }
      
      public function setData(param1:Array, param2:int, param3:Object, param4:int, param5:Boolean = false) : void
      {
         var ungetId:int;
         var idI:int = 0;
         var max:int = 0;
         var index:int = 0;
         var len:int = 0;
         var t:int = 0;
         var curPage:int = 0;
         var totPage:int = 0;
         var fashionSlot:FashionUI = null;
         var curFashionId:int = 0;
         var fashionArr:Array = param1;
         var htid:int = param2;
         var model:Object = param3;
         var curShowId:int = param4;
         var pushBoolen:Boolean = param5;
         idI = fashionArr.indexOf(2100011);
         if(idI != -1)
         {
            fashionArr.splice(idI,1);
         }
         this.fashionIdArr = fashionArr;
         this.showFashionId = curShowId;
         this.curHtid = htid;
         this.curModel = model;
         ungetId = int(XmlManager.fashionPrizeXML.children().(@htid == curHtid).attribute("ungetid"));
         if(pushBoolen)
         {
            this.fashionIdArr.splice(0,0,0);
            this.fashionIdArr.push(ungetId);
            pushBoolen = false;
         }
         max = int(this.fashionIdArr.length);
         if(max % this.MAX_PAGE_NUM != 0)
         {
            len = this.MAX_PAGE_NUM - max % this.MAX_PAGE_NUM;
            t = 0;
            while(t < len)
            {
               this.fashionIdArr.push(ungetId);
               t++;
            }
         }
         max = int(this.fashionIdArr.length);
         if(max <= this.MAX_PAGE_NUM)
         {
            this.lookLb.visible = false;
         }
         else
         {
            this.lookLb.visible = true;
         }
         while(this._fashionContentSp.numChildren > 0)
         {
            this._fashionContentSp.removeChildAt(0);
         }
         index = 0;
         if(max > this.MAX_PAGE_NUM)
         {
            max = int(this.fashionIdArr.length);
            if(!this._horPage)
            {
               this._horPage = new PageNavigatorEnhance();
               this._horPage.x = 203 + 7;
               this._horPage.y = 140 + 17;
               this._horPage.endPage_btn.x += 40;
               this._horPage.nextPage_btn.x += 40;
               this._horPage.page_txt.visible = false;
               this._horPage.page_bg.visible = false;
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
            }
            this._horPage.totalPage = Math.ceil(max / this.MAX_PAGE_NUM);
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            curPage = int(this._horPage.currentPage);
            totPage = int(this._horPage.totalPage);
            index = (curPage - 1) * this.MAX_PAGE_NUM;
            max = curPage == totPage ? max : int(curPage * this.MAX_PAGE_NUM);
         }
         else
         {
            if(this._horPage)
            {
               this._horPage.visible = false;
            }
            max = int(this.fashionIdArr.length);
         }
         while(index < max)
         {
            fashionSlot = new FashionUI();
            curFashionId = int(fashionArr[index]);
            fashionSlot.setData(curFashionId,this.curModel,this.showFashionId);
            if(curFashionId >= 2100161 && curFashionId <= 2100166)
            {
               fashionSlot.nameIcon.x = 20;
            }
            fashionSlot._fashionButton.addEventListener(MouseEvent.CLICK,this.onAddCardHandler);
            fashionSlot.compositionBtn.addEventListener(MouseEvent.CLICK,this.compositionHandler);
            if(fashionSlot._fashionBg)
            {
               fashionSlot._fashionBg.addEventListener(MouseEvent.MOUSE_OVER,this.overHandler);
               fashionSlot._fashionBg.addEventListener(MouseEvent.MOUSE_OUT,this.outHandler);
            }
            if(fashionSlot.heroStand)
            {
               fashionSlot.heroStand.addEventListener(MouseEvent.MOUSE_OVER,this.overHandler);
               fashionSlot.heroStand.addEventListener(MouseEvent.MOUSE_OUT,this.outHandler);
            }
            fashionSlot.x = int(index % this.MAX_PAGE_NUM) * 175;
            this._fashionContentSp.addChildAt(fashionSlot,0);
            index++;
         }
         if(this._horPage != null)
         {
            this.addChildAt(this._horPage,0);
         }
         this.lookLb.text = StringUtil.substitute(Globalization.getString("fashionLookTxt.1"),curPage,totPage);
      }
      
      public function onAddCardHandler(param1:MouseEvent) : void
      {
         var _loc2_:MyEvent = new MyEvent(EVENT_CHANGE_FASHION);
         var _loc3_:Object = new Object();
         _loc3_ = param1.currentTarget.parent;
         _loc2_.obj = _loc3_;
         this.dispatchEvent(_loc2_);
         if(param1.currentTarget.parent)
         {
            param1.currentTarget.parent._fashionButton.filters = [FilterLib.enbaleFilter];
            param1.currentTarget.parent._fashionButton.mouseChildren = false;
            param1.currentTarget.parent._fashionButton.mouseEnabled = false;
            param1.currentTarget.parent._fashionButton.visible = true;
         }
      }
      
      public function compositionHandler(param1:MouseEvent) : void
      {
         var _loc2_:Object = new Object();
         _loc2_ = param1.currentTarget.parent;
         var _loc3_:CompositionAltWin = new CompositionAltWin();
         _loc3_.setFashionData(_loc2_);
         PopUpCenter.addPopUp(CompositionAltWin.NAME,_loc3_,true,true);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this.fashionIdArr,this.curHtid,this.curModel,this.showFashionId,false);
      }
      
      private function overHandler(param1:MouseEvent) : void
      {
         if(param1.currentTarget.parent.mc != null)
         {
            param1.currentTarget.parent.mc.visible = true;
         }
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         if(param1.currentTarget.parent.mc != null)
         {
            param1.currentTarget.parent.mc.visible = false;
         }
      }
   }
}

