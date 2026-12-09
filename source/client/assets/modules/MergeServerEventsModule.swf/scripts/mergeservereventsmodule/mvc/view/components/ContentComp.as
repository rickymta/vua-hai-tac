package mergeservereventsmodule.mvc.view.components
{
   import flash.events.Event;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mergeservereventsmodule.mvc.model.vo.RewardDataVO;
   import mergeservereventsmodule.mvc.utils.VectorUtilities;
   import mergeservereventsmodule.mvc.view.utils.GL;
   import mergeservereventsmodule.mvc.view.utils.TextStyle;
   import mergeservereventsmodule.mvc.view.utils.TextureName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ContentComp extends UISprite
   {
      
      private var _subtitles:Dictionary;
      
      private var _subtitleNow:UISkin;
      
      private var _subtitleBG:UISkin;
      
      private var _infos:Dictionary;
      
      private var _infoNow:UISprite;
      
      private var _rewards:Dictionary;
      
      private var _rewardNow:RewardComp;
      
      public function ContentComp()
      {
         super();
         this._setup();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         this._subtitleBG = addChild(UIManager.getUISkin(TextureName.SUBTITLE_BG)) as UISkin;
         this._subtitleBG.y = 12;
         this._subtitles = new Dictionary();
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.GROUP_BG)) as UISkin;
         _loc2_.x = 8;
         _loc2_.y = 60;
         _loc2_.setSize(476,340);
         var _loc3_:UISprite = addChild(new UISprite()) as UISprite;
         _loc3_.x = 17;
         _loc3_.y = 67;
         this._infos = new Dictionary();
         var _loc4_:UISkin = _loc3_.addChild(UIManager.getUISkin(TextureName.INFO_BG)) as UISkin;
         _loc4_.setSize(458,168);
         var _loc5_:UISkin = _loc3_.addChild(UIManager.getUISkin(TextureName.SPLIT_HORIZONTAL)) as UISkin;
         _loc5_.setSize(450,2);
         _loc5_.x = 4;
         _loc5_.y = 110;
         this._rewards = new Dictionary();
      }
      
      private function _setTitle(param1:int) : void
      {
         if(this._subtitleNow)
         {
            this._subtitleNow.visible = false;
         }
         if(this._subtitles[param1] == null)
         {
            this._subtitles[param1] = addChild(UIManager.getUISkin(TextureName.SUBTITLE + TextStyle.CHAR_UNDERLINE + param1));
         }
         this._subtitleNow = this._subtitles[param1];
         this._subtitleNow.x = (this._subtitleBG.width >> 1) - (this._subtitleNow.width >> 1) - 10;
         this._subtitleNow.y = 8;
         this._subtitleNow.visible = true;
      }
      
      private function _setInfo(param1:int, param2:Vector.<Vector.<String>>, param3:Array, param4:Array) : void
      {
         var _loc5_:Vector.<Label> = null;
         var _loc6_:UISprite = null;
         var _loc7_:String = null;
         if(this._infoNow)
         {
            this._infoNow.visible = false;
         }
         if(this._infos[param1] == null)
         {
            _loc6_ = addChild(new UISprite()) as UISprite;
            _loc5_ = new Vector.<Label>(3,true);
            _loc5_[0] = _loc6_.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
            _loc5_[0].wordWrap = true;
            _loc5_[0].width = 425;
            _loc5_[0].height = 100;
            _loc5_[0].text = param2[param1][1];
            _loc5_[1] = _loc6_.addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
            _loc5_[2] = _loc6_.addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
            _loc5_[1].y = 108;
            _loc5_[2].y = 128;
            _loc5_[1].text = Globalization.getString(GL.EVENTS_CONTENT) + param2[param1][2];
            _loc7_ = TextStyle.addZero(param3[1] + 1);
            _loc5_[2].text = Globalization.getString(GL.EVENTS_TIME) + StringUtil.substitute(Globalization.getString(GL.TIME_TEMPLATE),param3[0],_loc7_,param3[2],param3[3],param3[4],param3[5]) + "--" + StringUtil.substitute(Globalization.getString(GL.TIME_TEMPLATE),String(param4[param1].getFullYear()),TextStyle.addZero(param4[param1].getMonth() + 1),TextStyle.addZero(param4[param1].getDate()),TextStyle.addZero(param4[param1].getHours()),TextStyle.addZero(param4[param1].getMinutes()),TextStyle.addZero(param4[param1].getSeconds()));
            this._infos[param1] = _loc6_;
         }
         this._infoNow = this._infos[param1];
         this._infoNow.x = 30;
         this._infoNow.y = 76;
         this._infoNow.visible = true;
      }
      
      private function _setReward(param1:int, param2:Array, param3:Array) : void
      {
         var _loc4_:RewardDataVO = null;
         if(this._rewardNow)
         {
            this._rewardNow.visible = false;
         }
         if(this._rewards[param1] == null)
         {
            _loc4_ = new RewardDataVO();
            if(param1 == 3)
            {
               _loc4_.titles = [[TextureName.REWARD_TITLE_0,38,6],[TextureName.REWARD_TITLE_1,258,6]];
               _loc4_.shorts = [[TextureName.SPLIT_VERTICAL_SHORT,162,3]];
            }
            else
            {
               _loc4_.titles = [[TextureName.REWARD_TITLE_2,190,6]];
            }
            _loc4_.reward = param2[param1];
            _loc4_.startX = 0;
            if(param1 == 0 || param1 == 3)
            {
               _loc4_.startY = 4;
               _loc4_.colW = VectorUtilities.getFixedNum([161,280]);
               _loc4_.colCSS = VectorUtilities.getFixedString([TextStyle.INIT_CSS_FFFFFF,TextStyle.INIT_CSS_FFF600]);
               if(param1 == 0)
               {
                  _loc4_.startY = 8;
                  _loc4_.splitVOffset = -8;
                  _loc4_.splitHTop = 10;
                  _loc4_.splitHDown = 6;
                  _loc4_.received = true;
                  if(Boolean(param3) && Boolean(param3.length))
                  {
                     _loc4_.last = param3[0];
                  }
               }
            }
            else
            {
               _loc4_.startY = 40;
               _loc4_.colW = VectorUtilities.getFixedNum([440]);
               _loc4_.colCSS = VectorUtilities.getFixedString([TextStyle.INIT_CSS_FFF600_18]);
            }
            this._rewards[param1] = addChild(new RewardComp(_loc4_)) as RewardComp;
         }
         if(Boolean(param1 == 0) && Boolean(param3) && Boolean(param3.length))
         {
            (this._rewards[param1] as RewardComp).rewardBTN.enabled = param3[1];
         }
         this._rewardNow = this._rewards[param1];
         this._rewardNow.x = 21;
         this._rewardNow.y = 238;
         this._rewardNow.visible = true;
      }
      
      public function setContent(param1:Vector.<Vector.<String>>, param2:Array, param3:Array, param4:int, param5:Array, param6:Array) : void
      {
         this._setTitle(param4);
         this._setInfo(param4,param1,param2,param3);
         this._setReward(param4,param5,param6);
      }
      
      public function get rewards() : Dictionary
      {
         return this._rewards;
      }
   }
}

