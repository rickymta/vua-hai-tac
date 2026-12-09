package summerholidayonlinemodule.mvc.view.components
{
   import flash.text.TextFieldAutoSize;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.PrizeSlot;
   import mx.utils.StringUtil;
   import summerholidayonlinemodule.mvc.model.vo.RewardVO;
   import summerholidayonlinemodule.mvc.view.utils.GL;
   import summerholidayonlinemodule.mvc.view.utils.Texture;
   
   public class RewardComp extends UISprite
   {
      
      public static const BTN_RECEIVE:String = "btnReceive";
      
      private var _cumulative:Label;
      
      private var _rewarded:UISkin;
      
      private var _receive:Button;
      
      private var _box:UISprite;
      
      private var _lineMax:int = 6;
      
      private var _pageNav:BigPageNavigator;
      
      private var _rewardVO:RewardVO;
      
      private var _lv:int;
      
      public function RewardComp()
      {
         super();
         addChild(UIManager.getUISkin(Texture.REWARD_BG)) as UISkin;
         this._cumulative = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._cumulative.x = 2;
         this._cumulative.y = 18;
         this._cumulative.width = 90;
         this._cumulative.autoSize = TextFieldAutoSize.CENTER;
         this._box = addChild(new UISprite()) as UISprite;
         this._box.x = 97;
         this._box.y = 4;
         this._pageNav = addChild(new BigPageNavigator(301,55,UIManager.getMultiUISkin(Texture.LEFT_ARROW),UIManager.getMultiUISkin(Texture.RIGHT_ARROW))) as BigPageNavigator;
         this._pageNav.x = 86;
         this._pageNav.visible = false;
         this._rewarded = addChild(UIManager.getUISkin(Texture.REWARDED)) as UISkin;
         this._rewarded.x = 420;
         this._rewarded.visible = false;
         this._receive = addChild(new Button(GL.RECEIVE,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
         this._receive.x = 413;
         this._receive.y = 16;
         this._receive.name = BTN_RECEIVE;
         this._receive.visible = false;
         this._receive.enabled = false;
      }
      
      public function updateData(param1:RewardVO, param2:int) : void
      {
         this._rewardVO = param1;
         this._lv = param2;
         this._cumulative.htmlText = StringUtil.substitute(GL.CUMULATIVE,"<font color=\'#00FF00\'>" + int(param1.cumulative / 60000) + "</font>");
         var _loc3_:int = 0;
         var _loc4_:int = param1.num;
         if(_loc4_ > this._lineMax)
         {
            this._pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this._onPageChange);
            this._pageNav.totalPage = Math.ceil(_loc4_ / this._lineMax);
            this._pageNav.visible = true;
            _loc3_ = (this._pageNav.currentPage - 1) * this._lineMax;
            if(this._pageNav.currentPage != this._pageNav.totalPage)
            {
               _loc4_ = this._pageNav.currentPage * this._lineMax;
            }
         }
         this._updateSlots(_loc3_,_loc4_,param1.id,param2);
         this.updateRewarded(param1);
      }
      
      private function _updateSlots(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:PrizeSlot = null;
         var _loc6_:* = 0;
         this._box.dispose();
         while(param1 < param2)
         {
            _loc5_ = this._box.addChild(new PrizeSlot()) as PrizeSlot;
            _loc5_.setData(param3,param1 + 1,param4);
            _loc5_.x = (_loc5_.width + 3) * _loc6_++;
            param1++;
         }
      }
      
      public function updateRewarded(param1:RewardVO) : void
      {
         if(param1.rewarded)
         {
            this._rewarded.visible = true;
            this._receive.visible = false;
         }
         else
         {
            this._rewarded.visible = false;
            this._receive.visible = true;
            this._receive.enabled = param1.canReward;
         }
      }
      
      private function _onPageChange(param1:PageNavigatorEvent) : void
      {
         var _loc2_:int = (this._pageNav.currentPage - 1) * this._lineMax;
         var _loc3_:int = this._rewardVO.num;
         if(this._pageNav.currentPage != this._pageNav.totalPage)
         {
            _loc3_ = this._pageNav.currentPage * this._lineMax;
         }
         this._updateSlots(_loc2_,_loc3_,this._rewardVO.id,this._lv);
      }
      
      public function get rewardVO() : RewardVO
      {
         return this._rewardVO;
      }
   }
}

