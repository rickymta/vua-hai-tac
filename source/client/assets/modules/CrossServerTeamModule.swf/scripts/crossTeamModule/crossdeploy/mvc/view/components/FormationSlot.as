package crossTeamModule.crossdeploy.mvc.view.components
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class FormationSlot extends PersonSlot
   {
      
      public static const STATE_UNUSE:int = 1;
      
      public static const STATE_DRAG:int = 2;
      
      private var _sortMC:UISkin;
      
      protected var bg:UISkin;
      
      public function FormationSlot()
      {
         super();
         dragable = false;
         this.bg = addChild(UIManager.getUISkin("slot_unUse")) as UISkin;
         _itemSp.x = 13;
         _itemSp.y = 13;
         _slotbg.x = 13;
         _slotbg.y = 13;
         overbg.x = 13;
         overbg.y = 13;
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:PersonSlot = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         switch(param1)
         {
            case DragManager.DROP:
               if(!MainData.getInstance().teamChallengeData.isFirstOpen)
               {
                  if(TimeManager.getInstance().getTime() < MainData.getInstance().teamChallengeData.teamConquestCdTime)
                  {
                     _loc4_ = Number(MainData.getInstance().teamChallengeData.teamConquestCdTime);
                     _loc5_ = Number(TimeManager.getInstance().getTime());
                     _loc6_ = int((_loc4_ - _loc5_) / 1000);
                     _loc7_ = StringUtil.substitute(Globalization.getString("crossServerTeam.18"),_loc6_);
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc7_,
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     param2.sourceSp.dragOver();
                     param2.dragOver();
                     return;
                  }
               }
               if(dragable && _receiveDrag)
               {
                  _loc8_ = param2.sourceSp as PersonSlot;
                  _loc9_ = int(_loc8_.hero.hid);
                  _loc10_ = int(_loc8_.parent.getChildIndex(_loc8_));
                  _loc11_ = 0;
                  _loc12_ = int(this.parent.getChildIndex(this));
                  if(this.hero == null || this.hero.hid != _loc9_)
                  {
                     if(this.hero)
                     {
                        _loc11_ = int(this.hero.hid);
                     }
                     AppFacade.instance.sendNotification(NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE,[_loc9_,_loc10_,_loc11_,_loc12_]);
                  }
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this._sortMC && this._sortMC.parent && removeChild(this._sortMC);
         this._sortMC = null;
         _slotbg.parent && removeChild(_slotbg);
      }
      
      public function updateState(param1:int) : void
      {
         removeChild(this.bg);
         this.bg.dispose();
         this.bg = null;
         switch(param1)
         {
            case STATE_UNUSE:
               this.bg = addChildAt(UIManager.getUISkin("slot_unUse"),0) as UISkin;
               dragable = false;
               break;
            case STATE_DRAG:
               this.bg = addChildAt(UIManager.getUISkin("slot_drag"),0) as UISkin;
               dragable = true;
         }
      }
      
      public function updateSort(param1:int) : void
      {
         if(param1 == 0)
         {
            this._sortMC && this._sortMC.parent && removeChild(this._sortMC);
            this._sortMC = null;
         }
         else
         {
            this._sortMC = addChild(UIManager.getUISkin("sort_" + param1)) as UISkin;
            this._sortMC.x = 60;
         }
      }
      
      public function addItem(param1:HeroDetailData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         addChildAt(_slotbg,1);
         super.setItem(param1,param2,param3,param4);
      }
      
      override public function get width() : Number
      {
         return this.bg.width;
      }
      
      override public function get height() : Number
      {
         return this.bg.height;
      }
   }
}

