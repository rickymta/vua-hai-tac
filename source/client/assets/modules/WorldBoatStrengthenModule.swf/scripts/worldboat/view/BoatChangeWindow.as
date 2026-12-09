package worldboat.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BoatChangeWindow extends PopUpWindow
   {
      
      public static const NAME:String = "BoatChangeWindow";
      
      private var _pageBtn:BigPageNavigator;
      
      private var _curPage:int = 1;
      
      private var CurMaxNum:int = 5;
      
      private var boatArr:Array = [];
      
      private var boatNameArr:Array = [];
      
      private var boatLvlArr:Array = [];
      
      private var boatSp:Sprite;
      
      private var boatMaxFace:int;
      
      private var boatCurFace:int;
      
      private var closeButton:ImgButton;
      
      private var _isMonster:Boolean;
      
      public function BoatChangeWindow(param1:int, param2:int, param3:Boolean = false)
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:String = null;
         super(980,205,UIManager.getUISkin("worldBoatResultBg"),false);
         if(param3)
         {
            this.width = 920;
            this.height = 235;
         }
         this._isMonster = param3;
         this.boatMaxFace = param1;
         this.boatCurFace = param2;
         this.closeButton = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         this.closeButton.x = this.width - 30;
         this.closeButton.y = 5;
         addChild(this.closeButton);
         this._pageBtn = new BigPageNavigator(500,65,UIManager.getMultiUISkin("btn_left_soultansfer"),UIManager.getMultiUISkin("btn_right_soultansfer"));
         this._pageBtn.x = 285;
         this._pageBtn.y = 160;
         this._pageBtn.prePage_btn.x = -280;
         if(param3)
         {
            this._pageBtn.prePage_btn.y = -85;
         }
         else
         {
            this._pageBtn.prePage_btn.y = -95;
         }
         this._pageBtn.nextPage_btn.x = this.width - 305;
         this._pageBtn.nextPage_btn.y = this._pageBtn.prePage_btn.y;
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.closeButton.addEventListener(MouseEvent.CLICK,this.closeHandler);
         if(!param3)
         {
            _loc4_ = "";
            _loc4_ = XmlManager.worldBoatWar.children().attribute("boatView");
            _loc5_ = _loc4_.split(",");
            _loc6_ = _loc5_[0];
            _loc7_ = _loc5_[1];
            this.boatArr = _loc6_.split("|");
            this.boatNameArr = _loc7_.split("|");
            _loc8_ = "";
            if(!_loc8_)
            {
               _loc8_ = XmlManager.worldBoatWar.children().attribute("lowestLevel");
            }
            _loc9_ = _loc8_.split(",");
            _loc10_ = _loc9_[1];
            this.boatLvlArr = _loc10_.split("|");
         }
         this.boatSp = new Sprite();
         this.boatSp.x = 20;
         this.boatSp.y = -25;
         addChild(this.boatSp);
         addChild(this._pageBtn);
         if(param3)
         {
            this.initMonsterComp();
         }
         else
         {
            this.initComp(this.boatArr);
         }
      }
      
      private function initMonsterComp() : void
      {
         var _loc5_:BoatChangeComp = null;
         this.mouseEnabled = false;
         var _loc1_:Array = MonsterStrengthPanel.nepArr;
         while(this.boatSp.numChildren > 0)
         {
            this.boatSp.removeChildAt(0);
         }
         this._curPage = this._pageBtn.currentPage;
         this._pageBtn.init(this._curPage,Math.ceil(_loc1_.length / 4));
         var _loc2_:int = this._curPage * 4 - 4;
         var _loc3_:int = 0;
         var _loc4_:int = _loc2_;
         while(_loc4_ < _loc1_.length)
         {
            if(_loc3_ == 4)
            {
               break;
            }
            _loc3_++;
            _loc5_ = new BoatChangeComp(_loc1_[_loc4_].id,null,null,true,_loc1_[_loc4_].name,_loc1_[_loc4_].artID);
            _loc5_.curBoatId = _loc1_[_loc4_].id;
            if(_loc5_.curBoatId == this.boatCurFace)
            {
               _loc5_.fightIcon.visible = true;
            }
            else
            {
               _loc5_.fightIcon.visible = false;
            }
            _loc5_.y = 38;
            _loc5_.x = 10 + int(_loc4_ % 4) * 215;
            this.boatSp.addChild(_loc5_);
            if(_loc1_[_loc4_].isOK)
            {
               _loc5_.filters = [];
               _loc5_.buttonMode = true;
               _loc5_.addEventListener(MouseEvent.CLICK,this.clickMonsterHandler);
            }
            else
            {
               _loc5_.buttonMode = false;
               _loc5_.filters = [FilterLib.enbaleFilter];
            }
            _loc4_++;
         }
      }
      
      private function clickMonsterHandler(param1:MouseEvent) : void
      {
         var _loc2_:BoatChangeComp = param1.currentTarget as BoatChangeComp;
         if(_loc2_ != null && _loc2_.curBoatId > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_SETNEPID,_loc2_.curBoatId);
            this.close();
         }
      }
      
      private function closeHandler(param1:MouseEvent) : void
      {
         this.closeButton.removeEventListener(MouseEvent.CLICK,this.closeHandler);
         this.close();
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         if(this._isMonster)
         {
            this.initMonsterComp();
         }
         else
         {
            this.initComp(this.boatArr);
         }
      }
      
      private function initComp(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc6_:BoatChangeComp = null;
         while(this.boatSp.numChildren > 0)
         {
            this.boatSp.removeChildAt(0);
         }
         var _loc3_:int = int(param1.length);
         this._curPage = this._pageBtn.currentPage;
         var _loc4_:int = Math.ceil(_loc3_ / this.CurMaxNum);
         this._pageBtn.init(this._curPage,Math.ceil(_loc3_ / this.CurMaxNum));
         var _loc5_:int = this._curPage < _loc4_ ? int(this._curPage * this.CurMaxNum) : _loc3_;
         _loc2_ = (this._curPage - 1) * this.CurMaxNum;
         while(_loc2_ < _loc5_)
         {
            _loc6_ = new BoatChangeComp(int(param1[_loc2_]),this.boatNameArr,this.boatLvlArr);
            _loc6_.curBoatId = int(int(param1[_loc2_]));
            if(_loc6_.curBoatId == this.boatCurFace)
            {
               _loc6_.fightIcon.visible = true;
            }
            else
            {
               _loc6_.fightIcon.visible = false;
            }
            _loc6_.y = 40;
            _loc6_.x = int(_loc2_ % this.CurMaxNum) * 190;
            this.boatSp.addChild(_loc6_);
            if(int(param1[_loc2_]) <= this.boatMaxFace)
            {
               _loc6_.filters = [];
            }
            else
            {
               _loc6_.filters = [FilterLib.enbaleFilter];
            }
            _loc2_++;
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         if(param1.currentTarget.curBoatId <= this.boatMaxFace)
         {
            AppFacade.instance.sendNotification(NoticeConst.WORLD_BOAT_CHANGE_FACE,param1.currentTarget);
            this.close();
            return;
         }
         _loc2_ = XmlManager.worldBoatWar.children().attribute("lowestLevel");
         _loc3_ = _loc2_.split(",");
         _loc4_ = _loc3_[1];
         _loc5_ = _loc4_.split("|");
         _loc6_ = _loc3_[0];
         _loc7_ = _loc6_.split("|");
         _loc8_ = param1.currentTarget.curBoatId.toString();
         _loc9_ = _loc7_.indexOf(_loc8_);
         if(_loc9_ != -1)
         {
            _loc10_ = int(_loc5_[_loc9_]);
         }
         _loc11_ = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.7"),_loc10_);
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc11_,
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

