package ordeal.mvc.view.ui
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.manager.UIManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.MonsterData;
   import ordeal.mvc.data.RewardData;
   import ordeal.mvc.view.PartnerOrdealFightView;
   import util.Globalization;
   
   public class MonsterUI extends UISprite
   {
      
      protected var _data:MonsterData;
      
      protected var _rewardData:RewardData;
      
      protected var isBodyLoaded:Boolean;
      
      protected var button:Button;
      
      protected var avatarBody:UISprite;
      
      public function MonsterUI(param1:String)
      {
         super();
         this.avatarBody = new UISprite();
         this.avatarBody.buttonMode = true;
         this.avatarBody.setToolTip("");
         this.addChild(this.avatarBody);
         this.button = new Button(Globalization.getString("pertnerOrdeal.18"),null,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.addChild(this.button);
         this.button.y = 40;
      }
      
      public function refreshBody(param1:int) : void
      {
         var _loc6_:PlayerInfo = null;
         while(this.avatarBody.numChildren)
         {
            this.avatarBody.removeChildAt(0);
         }
         if(param1 % 2 == 1)
         {
            this.avatarBody.scaleX = -1;
            this.avatarBody.x = 15;
         }
         else
         {
            this.avatarBody.scaleX = 1;
            this.avatarBody.x = 15 + this.button.width / 2;
         }
         var _loc2_:Class = getDefinitionByName("train.map.player.HeroRole") as Class;
         var _loc3_:Object = new Object();
         var _loc4_:int = LevelInfo.getInstance().level;
         var _loc5_:MonsterData = LevelInfo.getInstance().levelList[_loc4_].monsterList[param1];
         _loc3_.armyId = _loc5_.armyId;
         _loc3_.utid = 0;
         _loc6_ = new PlayerInfo();
         _loc6_.uid = _loc3_.armyId;
         _loc6_.uniqueId = "army_" + _loc3_.armyId;
         _loc6_.type = PlayerType.teamTownBoss;
         _loc6_.name = "";
         _loc6_.typeid = _loc5_.modleName;
         _loc6_.roleTemplateID = _loc3_.utid;
         var _loc7_:Object = new _loc2_();
         _loc7_.info = _loc6_;
         _loc7_.head.setTxtColor(16772489);
         _loc7_.initRole(_loc6_.typeid,_loc6_.roleTemplateID,_loc6_.dress,4,1);
         _loc7_.scaleX = -1;
         this.avatarBody.addChild(_loc7_ as DisplayObject);
         this.avatarBody.setTipText("");
         this.avatarBody.setToolTip(StringUtil.substitute(Globalization.getString("pertnerOrdeal.27"),_loc5_.describe),UISprite.RIGHT_MIDDLE);
         this._data = _loc5_;
         this._rewardData = LevelInfo.getInstance().levelList[_loc4_].rewardList[param1];
         this.button.addEventListener(MouseEvent.CLICK,this.onButtonHandler);
      }
      
      protected function onButtonHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(PartnerOrdealFightView.NAME,new PartnerOrdealFightView(),true,true,this._data);
      }
      
      public function get rewardData() : RewardData
      {
         return this._rewardData;
      }
      
      public function get data() : MonsterData
      {
         return this._data;
      }
      
      public function refreshState(param1:int, param2:Boolean) : void
      {
         this.avatarBody.visible = true;
         if(param2)
         {
            this.button.enabled = false;
            if(param1 == 0)
            {
               this.button.text = Globalization.getString("pertnerOrdeal.18");
            }
            else
            {
               this.button.text = Globalization.getString("pertnerOrdeal.19");
            }
         }
         else if(param1 == 0)
         {
            this.button.text = Globalization.getString("pertnerOrdeal.18");
            this.button.enabled = true;
         }
         else
         {
            this.button.text = Globalization.getString("pertnerOrdeal.19");
            this.button.enabled = false;
         }
      }
   }
}

